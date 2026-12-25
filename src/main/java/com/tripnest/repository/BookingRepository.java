package com.tripnest.repository;

import com.tripnest.entity.Booking;
import com.tripnest.entity.Trip;
import com.tripnest.enums.BookingStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface BookingRepository extends JpaRepository<Booking, UUID> {

    List<Booking> findByTrip(Trip trip);

    List<Booking> findByTripTripId(UUID tripId);

    List<Booking> findByStatus(BookingStatus status);

    boolean existsByBookingReference(String bookingReference);
}