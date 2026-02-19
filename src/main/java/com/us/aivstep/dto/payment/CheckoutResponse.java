package com.us.aivstep.dto.payment;

import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CheckoutResponse {

    private String transactionReference;
    /**
     * URL thanh toán trực tiếp (PayOS). Nếu có, frontend redirect user tới đây.
     */
    private String paymentUrl;
    /**
     * URL để frontend POST form (SePAY). Nếu có cùng formParams, tạo form và submit.
     */
    private String postUrl;
    /**
     * Các field cho form POST (name -> value). Frontend tạo form method=POST action=postUrl, thêm input hidden cho từng entry, rồi submit.
     */
    private Map<String, String> formParams;
    private String currency;
    private String orderAmount;
    private Integer diamondAmount;
}
