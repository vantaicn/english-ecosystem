package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Map;
import lombok.Data;

/** PayOS webhook request body. */
@Data
@JsonIgnoreProperties(ignoreUnknown = true)
public class PayosWebhookPayload {

    private String code;
    private String desc;
    private Boolean success;
    private Map<String, Object> data;
    private String signature;

    /** orderCode from data (Long or Integer). */
    public Long getOrderCodeFromData() {
        if (data == null) return null;
        Object o = data.get("orderCode");
        if (o == null) return null;
        if (o instanceof Number) return ((Number) o).longValue();
        try {
            return Long.parseLong(o.toString());
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
