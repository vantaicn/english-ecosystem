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
     * URL để frontend POST form (action của form). SePAY chỉ chấp nhận POST tới đây, sau đó redirect sang trang thanh toán.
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
