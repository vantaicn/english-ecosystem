package com.us.aivstep.service.impl;

import com.us.aivstep.dto.payment.DiamondPackageResponse;
import com.us.aivstep.dto.payment.InitiatePaymentRequest;
import com.us.aivstep.dto.payment.PaymentTransactionResponse;
import com.us.aivstep.dto.payment.PaymentUrlResponse;
import com.us.aivstep.entity.DiamondDefinition;
import com.us.aivstep.entity.PaymentTransaction;
import com.us.aivstep.enums.payment.DiamondTransactionType;
import com.us.aivstep.enums.payment.PaymentMethod;
import com.us.aivstep.enums.payment.PaymentStatus;
import com.us.aivstep.repository.DiamondDefinitionRepository;
import com.us.aivstep.repository.PaymentTransactionRepository;
import com.us.aivstep.service.DiamondService;
import com.us.aivstep.service.PaymentService;
import com.us.aivstep.service.payment.PaymentGatewayService;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
@Slf4j
public class PaymentServiceImpl implements PaymentService {

    private final DiamondDefinitionRepository diamondDefinitionRepository;
    private final PaymentTransactionRepository paymentTransactionRepository;
    private final DiamondService diamondService;
    private final List<PaymentGatewayService> paymentGateways;

    public PaymentServiceImpl(DiamondDefinitionRepository diamondDefinitionRepository,
                              PaymentTransactionRepository paymentTransactionRepository,
                              DiamondService diamondService,
                              List<PaymentGatewayService> paymentGateways) {
        this.diamondDefinitionRepository = diamondDefinitionRepository;
        this.paymentTransactionRepository = paymentTransactionRepository;
        this.diamondService = diamondService;
        this.paymentGateways = paymentGateways;
    }

    @Override
    @Transactional(readOnly = true)
    public List<DiamondPackageResponse> getAvailablePackages() {
        List<DiamondDefinition> packages = diamondDefinitionRepository
            .findByTransactionType(DiamondTransactionType.RECHARGE);
        
        return packages.stream()
            .map(DiamondPackageResponse::fromEntity)
            .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public PaymentUrlResponse initiatePayment(InitiatePaymentRequest request, Long userId) {
        log.info("Initiating payment for user: {}, package: {}, method: {}", 
            userId, request.getRuleCode(), request.getPaymentMethod());

        // Validate diamond package
        DiamondDefinition definition = diamondDefinitionRepository.findByRuleCode(request.getRuleCode())
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Diamond package not found"));

        if (definition.getTransactionType() != DiamondTransactionType.RECHARGE) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid package type");
        }

        // Validate payment method
        PaymentMethod paymentMethod;
        try {
            paymentMethod = PaymentMethod.valueOf(request.getPaymentMethod().toUpperCase());
        } catch (IllegalArgumentException e) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, 
                "Invalid payment method. Supported: SEPAY, PAYOS");
        }

        // Get payment gateway
        PaymentGatewayService gateway = paymentGateways.stream()
            .filter(g -> g.getPaymentMethod().equals(paymentMethod.name()))
            .findFirst()
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.BAD_REQUEST, 
                "Payment gateway not available: " + paymentMethod));

        // Create payment transaction
        String transactionReference = generateTransactionReference();
        PaymentTransaction transaction = PaymentTransaction.builder()
            .userId(userId)
            .transactionReference(transactionReference)
            .definitionRuleCode(definition.getRuleCode())
            .amount(definition.getPrice())
            .currency(definition.getCurrency())
            .diamondAmount(definition.getDiamondAmount())
            .status(PaymentStatus.PENDING)
            .paymentMethod(paymentMethod.name())
            .build();

        paymentTransactionRepository.save(transaction);
        log.info("Created payment transaction: {}", transactionReference);

        // Create payment URL
        try {
            PaymentUrlResponse response = gateway.createPaymentUrl(transaction, request.getReturnUrl());
            log.info("Payment URL created successfully for transaction: {}", transactionReference);
            return response;
        } catch (Exception e) {
            log.error("Failed to create payment URL", e);
            transaction.setStatus(PaymentStatus.FAILED);
            transaction.setGatewayMessage("Failed to create payment URL: " + e.getMessage());
            paymentTransactionRepository.save(transaction);
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, 
                "Failed to create payment URL");
        }
    }

    @Override
    @Transactional
    public void handlePaymentCallback(String paymentMethod, Map<String, String> params, String signature) {
        log.info("Handling payment callback from: {}", paymentMethod);

        // Get payment gateway
        PaymentGatewayService gateway = paymentGateways.stream()
            .filter(g -> g.getPaymentMethod().equalsIgnoreCase(paymentMethod))
            .findFirst()
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.BAD_REQUEST, 
                "Unknown payment method: " + paymentMethod));

        // Verify signature
        if (!gateway.verifySignature(params, signature)) {
            log.error("Invalid signature for payment callback from: {}", paymentMethod);
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Invalid signature");
        }

        // Get transaction reference from params
        String transactionReference = params.getOrDefault("transaction_reference", 
            params.getOrDefault("order_code", 
                params.get("orderCode")));

        if (transactionReference == null) {
            log.error("Transaction reference not found in callback params");
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Transaction reference missing");
        }

        // Find payment transaction
        PaymentTransaction transaction = paymentTransactionRepository
            .findByTransactionReference(transactionReference)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, 
                "Payment transaction not found: " + transactionReference));

        // Check if already processed (idempotency)
        if (transaction.getStatus() == PaymentStatus.SUCCESS) {
            log.info("Transaction already processed: {}", transactionReference);
            return;
        }

        // Process payment based on status
        String paymentStatus = params.get("status");
        String gatewayTransactionId = params.get("gateway_transaction_id");

        if ("SUCCESS".equalsIgnoreCase(paymentStatus) || "PAID".equalsIgnoreCase(paymentStatus)) {
            // Success - add diamonds
            transaction.setStatus(PaymentStatus.SUCCESS);
            transaction.setGatewayTransactionId(gatewayTransactionId);
            transaction.setCompletedAt(Instant.now());
            transaction.setGatewayMessage("Payment successful");
            paymentTransactionRepository.save(transaction);

            // Add diamonds to user
            diamondService.addDiamonds(
                transaction.getUserId(),
                transaction.getDiamondAmount(),
                transaction.getDefinitionRuleCode(),
                transaction.getId()
            );

            log.info("Payment successful for transaction: {}", transactionReference);
        } else {
            // Failed
            transaction.setStatus(PaymentStatus.FAILED);
            transaction.setGatewayTransactionId(gatewayTransactionId);
            transaction.setCompletedAt(Instant.now());
            transaction.setGatewayMessage("Payment failed: " + paymentStatus);
            paymentTransactionRepository.save(transaction);

            log.warn("Payment failed for transaction: {}", transactionReference);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public Page<PaymentTransactionResponse> getPaymentHistory(Long userId, Pageable pageable) {
        Page<PaymentTransaction> transactions = paymentTransactionRepository.findByUserId(userId, pageable);
        return transactions.map(PaymentTransactionResponse::fromEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public PaymentTransactionResponse getPaymentTransaction(Long transactionId, Long userId) {
        PaymentTransaction transaction = paymentTransactionRepository.findById(transactionId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Transaction not found"));

        // Check authorization
        if (!transaction.getUserId().equals(userId)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Access denied");
        }

        return PaymentTransactionResponse.fromEntity(transaction);
    }

    @Override
    @Transactional
    @Scheduled(fixedDelay = 900000) // Run every 15 minutes
    public void reconcilePendingTransactions() {
        log.info("Starting reconciliation of pending transactions");

        // Find pending transactions older than 30 minutes
        Instant threshold = Instant.now().minus(30, ChronoUnit.MINUTES);
        List<PaymentTransaction> pendingTransactions = paymentTransactionRepository
            .findPendingTransactionsOlderThan(PaymentStatus.PENDING, threshold);

        log.info("Found {} pending transactions to reconcile", pendingTransactions.size());

        for (PaymentTransaction transaction : pendingTransactions) {
            try {
                // Get payment gateway
                PaymentGatewayService gateway = paymentGateways.stream()
                    .filter(g -> g.getPaymentMethod().equals(transaction.getPaymentMethod()))
                    .findFirst()
                    .orElse(null);

                if (gateway == null) {
                    log.warn("Gateway not found for transaction: {}", transaction.getTransactionReference());
                    continue;
                }

                // Query payment status from gateway
                String status = gateway.queryPaymentStatus(transaction.getTransactionReference());

                if ("SUCCESS".equalsIgnoreCase(status)) {
                    // Payment was successful but callback was missed
                    transaction.setStatus(PaymentStatus.SUCCESS);
                    transaction.setCompletedAt(Instant.now());
                    transaction.setGatewayMessage("Payment reconciled as successful");
                    paymentTransactionRepository.save(transaction);

                    // Add diamonds
                    diamondService.addDiamonds(
                        transaction.getUserId(),
                        transaction.getDiamondAmount(),
                        transaction.getDefinitionRuleCode(),
                        transaction.getId()
                    );

                    log.info("Reconciled transaction as success: {}", transaction.getTransactionReference());
                } else if ("FAILED".equalsIgnoreCase(status) || "CANCELLED".equalsIgnoreCase(status)) {
                    transaction.setStatus(PaymentStatus.FAILED);
                    transaction.setCompletedAt(Instant.now());
                    transaction.setGatewayMessage("Payment reconciled as failed");
                    paymentTransactionRepository.save(transaction);

                    log.info("Reconciled transaction as failed: {}", transaction.getTransactionReference());
                }
            } catch (Exception e) {
                log.error("Error reconciling transaction: " + transaction.getTransactionReference(), e);
            }
        }

        log.info("Reconciliation completed");
    }

    private String generateTransactionReference() {
        return "TXN_" + System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}
