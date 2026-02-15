package com.us.aivstep.service;

import com.us.aivstep.config.SepayProperties;
import com.us.aivstep.dto.payment.CheckoutRequest;
import com.us.aivstep.dto.payment.CheckoutResponse;
import com.us.aivstep.dto.payment.SepayIpnPayload;
import com.us.aivstep.entity.DiamondDefinition;
import com.us.aivstep.entity.DiamondTransaction;
import com.us.aivstep.entity.PaymentTransaction;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.payment.CurrencyType;
import com.us.aivstep.enums.payment.DiamondTransactionType;
import com.us.aivstep.enums.payment.PaymentStatus;
import com.us.aivstep.repository.DiamondDefinitionRepository;
import com.us.aivstep.repository.DiamondTransactionRepository;
import com.us.aivstep.repository.PaymentTransactionRepository;
import com.us.aivstep.repository.UserRepository;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class PaymentService {

    private final SepayProperties sepayProperties;
    private final SepaySignatureHelper sepaySignatureHelper;
    private final DiamondDefinitionRepository diamondDefinitionRepository;
    private final PaymentTransactionRepository paymentTransactionRepository;
    private final DiamondTransactionRepository diamondTransactionRepository;
    private final UserRepository userRepository;

    private static final String OPERATION_PURCHASE = "PURCHASE";
    private static final String PAYMENT_METHOD_BANK_TRANSFER = "BANK_TRANSFER";

    /**
     * Create SePAY checkout: save PENDING payment_transaction, return payment URL.
     * Only VND RECHARGE packs supported.
     */
    @Transactional
    public CheckoutResponse createSepayCheckout(Long userId, CheckoutRequest request) {
        DiamondDefinition definition = diamondDefinitionRepository.findByRuleCode(request.getDefinitionRuleCode())
            .orElseThrow(() -> new IllegalArgumentException("Invalid definition_rule_code: " + request.getDefinitionRuleCode()));

        if (definition.getTransactionType() != DiamondTransactionType.RECHARGE) {
            throw new IllegalArgumentException("Only RECHARGE packs are allowed for checkout");
        }
        if (definition.getCurrency() != CurrencyType.VND) {
            throw new IllegalArgumentException("SePAY only supports VND; use a VND pack");
        }
        if (definition.getPrice() == null || definition.getPrice().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Pack price not configured");
        }

        String transactionReference = "INV_" + System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 8);
        Instant now = Instant.now();

        PaymentTransaction pt = PaymentTransaction.builder()
            .userId(userId)
            .transactionReference(transactionReference)
            .definitionRuleCode(definition.getRuleCode())
            .amount(definition.getPrice())
            .currency(definition.getCurrency())
            .diamondAmount(definition.getDiamondAmount())
            .status(PaymentStatus.PENDING)
            .paymentMethod("SePAY")
            .createdAt(now)
            .build();
        paymentTransactionRepository.save(pt);

        long orderAmountVnd = definition.getPrice().longValue();
        String orderAmountStr = String.valueOf(orderAmountVnd);
        String orderDescription = "Nap kim cuong " + definition.getDiamondAmount() + " - " + definition.getRuleCode();
        String customerId = String.valueOf(userId);

        String signedString = sepaySignatureHelper.buildSignedString(
            sepayProperties.getMerchantId(),
            OPERATION_PURCHASE,
            PAYMENT_METHOD_BANK_TRANSFER,
            orderAmountStr,
            "VND",
            transactionReference,
            orderDescription,
            customerId,
            sepayProperties.getSuccessUrl(),
            sepayProperties.getErrorUrl(),
            sepayProperties.getCancelUrl()
        );
        String signature = sepaySignatureHelper.sign(signedString, sepayProperties.getSecretKey());

        String baseUrl = sepayProperties.getBaseUrl() != null ? sepayProperties.getBaseUrl().replaceAll("/$", "") : "https://pay-sandbox.sepay.vn";
        String initPath = sepayProperties.getCheckoutInitPath() != null && sepayProperties.getCheckoutInitPath().startsWith("/")
            ? sepayProperties.getCheckoutInitPath()
            : "/" + (sepayProperties.getCheckoutInitPath() != null ? sepayProperties.getCheckoutInitPath() : "v1/checkout/init");
        String postUrl = baseUrl + initPath;

        Map<String, String> formParams = new LinkedHashMap<>();
        formParams.put("merchant", sepayProperties.getMerchantId());
        formParams.put("operation", OPERATION_PURCHASE);
        formParams.put("payment_method", PAYMENT_METHOD_BANK_TRANSFER);
        formParams.put("order_amount", orderAmountStr);
        formParams.put("currency", "VND");
        formParams.put("order_invoice_number", transactionReference);
        formParams.put("order_description", orderDescription);
        formParams.put("customer_id", customerId);
        formParams.put("success_url", sepayProperties.getSuccessUrl());
        formParams.put("error_url", sepayProperties.getErrorUrl());
        formParams.put("cancel_url", sepayProperties.getCancelUrl());
        formParams.put("signature", signature);

        return CheckoutResponse.builder()
            .transactionReference(transactionReference)
            .postUrl(postUrl)
            .formParams(formParams)
            .currency("VND")
            .orderAmount(orderAmountStr)
            .diamondAmount(definition.getDiamondAmount())
            .build();
    }

    /**
     * Handle SePAY IPN: on ORDER_PAID, update payment_transactions, insert diamond_transactions, update users.diamond.
     * balance_after = latest diamond_transaction.balance_after for user + this payment's diamond_amount.
     */
    @Transactional
    public void handleSepayIpn(SepayIpnPayload payload) {
        if (payload.getOrder() == null || payload.getOrder().getOrderInvoiceNumber() == null) {
            log.warn("SePAY IPN missing order or order_invoice_number");
            return;
        }
        String orderInvoiceNumber = payload.getOrder().getOrderInvoiceNumber();

        PaymentTransaction pt = paymentTransactionRepository.findByTransactionReference(orderInvoiceNumber)
            .orElseGet(() -> {
                log.warn("SePAY IPN unknown transaction_reference: {}", orderInvoiceNumber);
                return null;
            });
        if (pt == null) return;
        if (pt.getStatus() == PaymentStatus.SUCCESS) {
            log.info("SePAY IPN already processed: {}", orderInvoiceNumber);
            return;
        }

        if ("ORDER_PAID".equals(payload.getNotificationType())) {
            Instant now = Instant.now();
            pt.setStatus(PaymentStatus.SUCCESS);
            pt.setUpdatedAt(now);
            pt.setCompletedAt(now);
            pt.setGatewayTransactionId(payload.getTransaction() != null ? payload.getTransaction().getTransactionId() : null);
            pt.setGatewayMessage(payload.getTransaction() != null ? payload.getTransaction().getTransactionStatus() : null);
            paymentTransactionRepository.save(pt);

            int diamondAmount = pt.getDiamondAmount();
            Long userId = pt.getUserId();

            int previousBalance = diamondTransactionRepository.findFirstByUserIdOrderByCreatedAtDescIdDesc(userId)
                .map(DiamondTransaction::getBalanceAfter)
                .orElse(0);
            int balanceAfter = previousBalance + diamondAmount;

            DiamondTransaction dt = DiamondTransaction.builder()
                .userId(userId)
                .amount(diamondAmount)
                .definitionRuleCode(pt.getDefinitionRuleCode())
                .transactionType(DiamondTransactionType.RECHARGE)
                .paymentTransactionId(pt.getId())
                .balanceAfter(balanceAfter)
                .createdAt(now)
                .build();
            diamondTransactionRepository.save(dt);

            userRepository.findById(userId).ifPresent(u -> {
                u.setDiamond(balanceAfter);
                userRepository.save(u);
            });

            log.info("SePAY IPN ORDER_PAID processed: ref={}, userId={}, diamonds={}, balanceAfter={}",
                orderInvoiceNumber, userId, diamondAmount, balanceAfter);
        } else if ("TRANSACTION_VOID".equals(payload.getNotificationType())) {
            Instant now = Instant.now();
            pt.setStatus(PaymentStatus.FAILED);
            pt.setUpdatedAt(now);
            pt.setCompletedAt(now);
            pt.setGatewayMessage("TRANSACTION_VOID");
            paymentTransactionRepository.save(pt);
            log.info("SePAY IPN TRANSACTION_VOID: {}", orderInvoiceNumber);
        }
    }
}
