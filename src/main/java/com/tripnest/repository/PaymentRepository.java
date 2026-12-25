package com.tripnest.repository;

import com.tripnest.entity.Payment;
import com.tripnest.entity.Booking;
import com.tripnest.enums.PaymentStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface PaymentRepository extends JpaRepository<Payment, UUID> {

    List<Payment> findByBooking(Booking booking);

    List<Payment> findByBookingBookingId(UUID bookingId);

    List<Payment> findByStatus(PaymentStatus status);

    boolean existsByTransactionId(String transactionId);
}