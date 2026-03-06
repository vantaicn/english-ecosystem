package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.PAYMENT_ADMIN_HISTORY_SUCCESS;
import static com.us.aivstep.constant.Message.PAYMENT_CHECKOUT_SUCCESS;
import static com.us.aivstep.constant.Message.PAYMENT_HISTORY_SUCCESS;
import static com.us.aivstep.constant.Message.PAYMENT_PACKAGES_SUCCESS;
import static com.us.aivstep.constant.Message.PAYMENT_TOKEN_USAGE_SUCCESS;
import static com.us.aivstep.constant.Message.PAYMENT_WALLET_SUMMARY_SUCCESS;

import com.us.aivstep.config.SepayProperties;
import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.payment.CheckoutRequest;
import com.us.aivstep.dto.payment.CheckoutResponse;
import com.us.aivstep.dto.payment.PaymentHistoryResponse;
import com.us.aivstep.dto.payment.PayosWebhookPayload;
import com.us.aivstep.dto.payment.SepayIpnPayload;
import com.us.aivstep.dto.payment.TokenPackageResponse;
import com.us.aivstep.dto.payment.TokenUsageStatsResponse;
import com.us.aivstep.dto.payment.WalletSummaryResponse;
import com.us.aivstep.service.PaymentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/payments")
@RequiredArgsConstructor
@Slf4j
@Tag(name = "Payment", description = "Payment gateways (SePAY, PayOS) checkout and webhooks")
public class PaymentController {

    private final PaymentService paymentService;
    private final SepayProperties sepayProperties;

    @Operation(summary = "Get wallet summary", description = "Returns total deposited (sum payment_transactions SUCCESS), current token balance (last token_transactions.balance_after), total tokens spent (sum |amount| where type=GIVE).")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Wallet summary retrieved", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @GetMapping("/summary")
    public ResponseEntity<?> getWalletSummary() {
        Long userId = AuthUtil.getCurrentUserId();
        WalletSummaryResponse data = paymentService.getWalletSummary(userId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PAYMENT_WALLET_SUMMARY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get token usage statistics",
        description = "Returns total tokens used (type=USE), current balance, and per-feature breakdown. "
            + "Optional `from` and `to` query params (ISO-8601, e.g. 2026-03-01T00:00:00Z) to filter by time range. "
            + "Omit both for all-time stats.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Token usage stats retrieved", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @GetMapping("/token-usage")
    public ResponseEntity<?> getTokenUsageStats(
        @Parameter(description = "Start time (ISO-8601)", example = "2026-03-01T00:00:00Z")
        @RequestParam(required = false) java.time.Instant from,
        @Parameter(description = "End time (ISO-8601)", example = "2026-03-31T23:59:59Z")
        @RequestParam(required = false) java.time.Instant to) {
        Long userId = AuthUtil.getCurrentUserId();
        TokenUsageStatsResponse data = paymentService.getTokenUsageStats(userId, from, to);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PAYMENT_TOKEN_USAGE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get payment history", description = "Returns paginated payment history for the authenticated user (from payment_transactions).")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Payment history retrieved", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @GetMapping("/history")
    public ResponseEntity<?> getPaymentHistory(
        @Parameter(description = "Page number (1-based)", example = "1") @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10") @RequestParam(defaultValue = "10") Integer size) {
        Long userId = AuthUtil.getCurrentUserId();
        PaymentHistoryResponse data = paymentService.getPaymentHistory(userId, page, size);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PAYMENT_HISTORY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Admin: get all payment transactions", description = "Returns paginated list of all payment_transactions with total count. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Payment history retrieved", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden (Admin only)", content = @Content)
    })
    @GetMapping("/admin/history")
    public ResponseEntity<?> getAdminPaymentHistory(
        @Parameter(description = "Page number (1-based)", example = "1") @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10") @RequestParam(defaultValue = "10") Integer size) {
        PaymentHistoryResponse data = paymentService.getAdminPaymentHistory(page, size);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PAYMENT_ADMIN_HISTORY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get token packages", description = "Returns token packages (token_definition where type = RECHARGE and is_active = true) for checkout.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Token packages retrieved", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @GetMapping("/packages")
    public ResponseEntity<?> getTokenPackages() {
        List<TokenPackageResponse> data = paymentService.getTokenPackages();
        Map<String, Object> response = new HashMap<>();
        response.put("message", PAYMENT_PACKAGES_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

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
