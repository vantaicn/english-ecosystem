package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

/**
 * SePAY IPN (Instant Payment Notification) request body.
 * @see <a href="https://developer.sepay.vn/en/cong-thanh-toan/IPN">SePay IPN</a>
 */
@Data
public class SepayIpnPayload {

    private Integer timestamp;

    @JsonProperty("notification_type")
    private String notificationType; // ORDER_PAID, TRANSACTION_VOID

    private OrderPayload order;
    private TransactionPayload transaction;
    private CustomerPayload customer;

    @Data
    public static class OrderPayload {
        private String id;
        @JsonProperty("order_id")
        private String orderId;
        @JsonProperty("order_status")
        private String orderStatus;
        @JsonProperty("order_currency")
        private String orderCurrency;
        @JsonProperty("order_amount")
        private String orderAmount;
        @JsonProperty("order_invoice_number")
        private String orderInvoiceNumber;
        @JsonProperty("custom_data")
        private List<?> customData;
        @JsonProperty("order_description")
        private String orderDescription;
    }

    @Data
    public static class TransactionPayload {
        private String id;
        @JsonProperty("payment_method")
        private String paymentMethod;
        @JsonProperty("transaction_id")
        private String transactionId;
        @JsonProperty("transaction_status")
        private String transactionStatus;
        @JsonProperty("transaction_amount")
        private String transactionAmount;
    }

    @Data
    public static class CustomerPayload {
        private String id;
        @JsonProperty("customer_id")
        private String customerId;
    }
}
