package com.us.aivstep.entity;

import com.us.aivstep.enums.payment.CurrencyType;
import com.us.aivstep.enums.payment.DiamondTransactionType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "diamond_definitions")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DiamondDefinition {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "rule_code", nullable = false, unique = true, length = 100)
    private String ruleCode;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String description;

    @Column(name = "diamond_amount", nullable = false)
    private Integer diamondAmount;

    @Enumerated(EnumType.STRING)
    @Column(name = "transaction_type", columnDefinition = "diamond_transaction_type_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private DiamondTransactionType transactionType;

    @Column(precision = 12, scale = 2)
    private BigDecimal price;

    @Enumerated(EnumType.STRING)
    @Column(columnDefinition = "currency_type_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private CurrencyType currency;
}
