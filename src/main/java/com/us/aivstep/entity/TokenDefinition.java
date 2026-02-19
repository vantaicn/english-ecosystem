package com.us.aivstep.entity;

import com.us.aivstep.enums.payment.CurrencyType;
import com.us.aivstep.enums.payment.TokenDefinitionType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.Instant;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "token_definition")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TokenDefinition {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "created_at")
    private Instant createdAt;

    @Column(name = "updated_at")
    private Instant updatedAt;

    @Column(nullable = false, unique = true, length = 255)
    private String code;

    @Column(name = "is_active", nullable = false)
    @Builder.Default
    private Boolean isActive = true;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(name = "token_amount")
    private Integer tokenAmount;

    @Column(name = "current_price", precision = 12, scale = 2)
    private BigDecimal currentPrice;

    @Enumerated(EnumType.STRING)
    @Column(columnDefinition = "currency_type_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private CurrencyType currency;

    @Enumerated(EnumType.STRING)
    @Column(columnDefinition = "token_definition_type")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private TokenDefinitionType type;
}
