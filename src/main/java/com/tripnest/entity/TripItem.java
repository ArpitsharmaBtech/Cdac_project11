package com.tripnest.entity;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "trip_items")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class TripItem {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID tripItemId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "trip_id", nullable = false)
    private Trip trip;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "option_id", nullable = false)
    private TravelOption travelOption;

    @Column(nullable = false)
    private Integer quantity = 1;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal priceAtSelection;
}