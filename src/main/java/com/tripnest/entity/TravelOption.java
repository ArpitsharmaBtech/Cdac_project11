
package com.tripnest.entity;

import com.tripnest.enums.TravelCategory;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "travel_options")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class TravelOption {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID optionId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TravelCategory category;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(columnDefinition = "TEXT")
    private String description;

    private String location;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal price;

    private Double rating;

    private String provider;

    private String externalId;

    @Column(columnDefinition = "JSON")
    private String details;

    private Boolean isDummy = true;

    private Boolean isActive = true;
}
