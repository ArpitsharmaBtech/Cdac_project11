package com.tripnest.repository;

import com.tripnest.entity.TripItem;
import com.tripnest.entity.Trip;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface TripItemRepository extends JpaRepository<TripItem, UUID> {

    List<TripItem> findByTrip(Trip trip);

    List<TripItem> findByTripTripId(UUID tripId);

    void deleteByTripTripId(UUID tripId);
}