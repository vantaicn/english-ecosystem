package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.PAYMENT_CHECKOUT_SUCCESS;

import com.us.aivstep.config.SepayProperties;
import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.payment.CheckoutRequest;
import com.us.aivstep.dto.payment.CheckoutResponse;
import com.us.aivstep.dto.payment.PayosWebhookPayload;
import com.us.aivstep.dto.payment.SepayIpnPayload;
import com.us.aivstep.service.PaymentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/payments")
@RequiredArgsConstructor
@Slf4j
@Tag(name = "Payment", description = "Payment gateways (SePAY, PayOS) checkout and webhooks")
public class PaymentController {

    private final PaymentService paymentService;
    private final SepayProperties sepayProperties;

    @Operation(summary = "Create SePAY checkout", description = "Create PENDING payment and return payment URL for VND recharge pack. User must be authenticated.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Checkout created", content = @Content),
        @ApiResponse(responseCode = "400", description = "Invalid rule_code or not VND", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @PostMapping("/sepay/checkout")
    public ResponseEntity<?> createSepayCheckout(@Valid @RequestBody CheckoutRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        CheckoutResponse data = paymentService.createSepayCheckout(userId, request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PAYMENT_CHECKOUT_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "SePAY IPN", description = "Callback from SePAY (do not call manually). Verifies X-Secret-Key and processes ORDER_PAID / TRANSACTION_VOID.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "IPN received"),
        @ApiResponse(responseCode = "401", description = "Invalid secret")
    })
    @PostMapping("/sepay/ipn")
    public ResponseEntity<?> sepayIpn(@RequestBody SepayIpnPayload payload, HttpServletRequest request) {
        String secretKey = sepayProperties.getIpnSecretKey() != null && !sepayProperties.getIpnSecretKey().isBlank()
            ? sepayProperties.getIpnSecretKey()
            : sepayProperties.getSecretKey();
        String headerSecret = request.getHeader("X-Secret-Key");
        if (secretKey == null || secretKey.isBlank() || !secretKey.equals(headerSecret)) {
            log.warn("SePAY IPN unauthorized: missing or invalid X-Secret-Key");
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        }
        paymentService.handleSepayIpn(payload);
        return ResponseEntity.ok().build();
    }

    @Operation(summary = "Create PayOS checkout", description = "Create PENDING payment, call PayOS API, return paymentUrl (redirect user to PayOS). User must be authenticated.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Checkout created", content = @Content),
        @ApiResponse(responseCode = "400", description = "Invalid rule_code or not VND", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @PostMapping("/payos/checkout")
    public ResponseEntity<?> createPayosCheckout(@Valid @RequestBody CheckoutRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        CheckoutResponse data = paymentService.createPayosCheckout(userId, request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PAYMENT_CHECKOUT_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "PayOS webhook", description = "Callback from PayOS. Verifies signature (HMAC-SHA256 with checksum key) and processes payment success.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Webhook received"),
        @ApiResponse(responseCode = "400", description = "Invalid signature")
    })
    @PostMapping("/payos/webhook")
    public ResponseEntity<?> payosWebhook(@RequestBody PayosWebhookPayload payload) {
        try {
            paymentService.handlePayosWebhook(payload);
            return ResponseEntity.ok().build();
        } catch (IllegalArgumentException e) {
            log.warn("PayOS webhook rejected: {}", e.getMessage());
            return ResponseEntity.badRequest().build();
        }
    }
}
