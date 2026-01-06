package com.us.aivstep.controller;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.payment.DiamondBalanceResponse;
import com.us.aivstep.dto.payment.DiamondPackageResponse;
import com.us.aivstep.dto.payment.DiamondTransactionResponse;
import com.us.aivstep.dto.payment.InitiatePaymentRequest;
import com.us.aivstep.dto.payment.PaymentTransactionResponse;
import com.us.aivstep.dto.payment.PaymentUrlResponse;
import com.us.aivstep.service.DiamondService;
import com.us.aivstep.service.PaymentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/payments")
@Tag(name = "Payment Management", description = "APIs for payment and diamond management")
@Slf4j
public class PaymentController {

    private final PaymentService paymentService;
    private final DiamondService diamondService;

    public PaymentController(PaymentService paymentService, DiamondService diamondService) {
        this.paymentService = paymentService;
        this.diamondService = diamondService;
    }

    @Operation(summary = "Get available diamond packages",
        description = "Retrieves all available diamond packages for purchase")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Diamond packages retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = DiamondPackageResponse.class)))
    })
    @GetMapping("/packages")
    public ResponseEntity<Map<String, Object>> getAvailablePackages() {
        List<DiamondPackageResponse> packages = paymentService.getAvailablePackages();
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Diamond packages retrieved successfully");
        response.put("data", packages);
        
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Initiate payment",
        description = "Creates a payment transaction and returns payment URL")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Payment initiated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PaymentUrlResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Diamond package not found",
            content = @Content)
    })
    @PostMapping("/initiate")
    public ResponseEntity<Map<String, Object>> initiatePayment(
        @Valid @RequestBody InitiatePaymentRequest request
    ) {
        Long userId = AuthUtil.getCurrentUserId();
        PaymentUrlResponse paymentUrl = paymentService.initiatePayment(request, userId);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Payment initiated successfully");
        response.put("data", paymentUrl);
        
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Payment callback webhook",
        description = "Handles payment callback from payment gateway (SePay, PayOS)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Callback processed successfully"),
        @ApiResponse(responseCode = "400", description = "Invalid callback data"),
        @ApiResponse(responseCode = "401", description = "Invalid signature")
    })
    @PostMapping("/callback/{paymentMethod}")
    public ResponseEntity<Map<String, Object>> handlePaymentCallback(
        @Parameter(description = "Payment method (SEPAY, PAYOS)")
        @PathVariable String paymentMethod,
        @RequestParam Map<String, String> params,
        @RequestParam(required = false) String signature
    ) {
        log.info("Received payment callback from: {}", paymentMethod);
        
        paymentService.handlePaymentCallback(paymentMethod, params, signature);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Callback processed successfully");
        response.put("success", true);
        
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get payment history",
        description = "Retrieves payment transaction history for current user")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Payment history retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PaymentTransactionResponse.class)))
    })
    @GetMapping("/history")
    public ResponseEntity<Map<String, Object>> getPaymentHistory(
        @Parameter(description = "Page number (0-based)")
        @RequestParam(defaultValue = "0") int page,
        @Parameter(description = "Page size")
        @RequestParam(defaultValue = "20") int size
    ) {
        Long userId = AuthUtil.getCurrentUserId();
        Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "createdAt"));
        Page<PaymentTransactionResponse> history = paymentService.getPaymentHistory(userId, pageable);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Payment history retrieved successfully");
        response.put("data", history.getContent());
        response.put("pagination", Map.of(
            "current_page", history.getNumber(),
            "total_pages", history.getTotalPages(),
            "total_items", history.getTotalElements(),
            "page_size", history.getSize()
        ));
        
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get payment transaction details",
        description = "Retrieves detailed information about a specific payment transaction")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Transaction details retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PaymentTransactionResponse.class))),
        @ApiResponse(responseCode = "403", description = "Access denied"),
        @ApiResponse(responseCode = "404", description = "Transaction not found")
    })
    @GetMapping("/transactions/{transactionId}")
    public ResponseEntity<Map<String, Object>> getPaymentTransaction(
        @Parameter(description = "Transaction ID")
        @PathVariable Long transactionId
    ) {
        Long userId = AuthUtil.getCurrentUserId();
        PaymentTransactionResponse transaction = paymentService.getPaymentTransaction(transactionId, userId);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Transaction details retrieved successfully");
        response.put("data", transaction);
        
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get diamond balance",
        description = "Retrieves current diamond balance and statistics for current user")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Diamond balance retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = DiamondBalanceResponse.class)))
    })
    @GetMapping("/diamonds/balance")
    public ResponseEntity<Map<String, Object>> getDiamondBalance() {
        Long userId = AuthUtil.getCurrentUserId();
        DiamondBalanceResponse balance = diamondService.getDiamondBalance(userId);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Diamond balance retrieved successfully");
        response.put("data", balance);
        
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get diamond transaction history",
        description = "Retrieves diamond transaction history for current user")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Diamond history retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = DiamondTransactionResponse.class)))
    })
    @GetMapping("/diamonds/history")
    public ResponseEntity<Map<String, Object>> getDiamondHistory(
        @Parameter(description = "Page number (0-based)")
        @RequestParam(defaultValue = "0") int page,
        @Parameter(description = "Page size")
        @RequestParam(defaultValue = "20") int size
    ) {
        Long userId = AuthUtil.getCurrentUserId();
        Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "createdAt"));
        Page<DiamondTransactionResponse> history = diamondService.getDiamondHistory(userId, pageable);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Diamond history retrieved successfully");
        response.put("data", history.getContent());
        response.put("pagination", Map.of(
            "current_page", history.getNumber(),
            "total_pages", history.getTotalPages(),
            "total_items", history.getTotalElements(),
            "page_size", history.getSize()
        ));
        
        return ResponseEntity.ok(response);
    }
}
