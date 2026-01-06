package com.us.aivstep.enums.payment;

public enum PaymentMethod {
    SEPAY("SePay"),
    PAYOS("PayOS");

    private final String displayName;

    PaymentMethod(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }
}
