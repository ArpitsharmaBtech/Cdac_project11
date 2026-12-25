package com.tripnest.repository;


import com.tripnest.entity.EmailOtp;
import com.tripnest.entity.User;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;
import java.util.UUID;

public interface EmailOtpRepository
        extends JpaRepository<EmailOtp, UUID> {

    Optional<EmailOtp> findByEmailAndIsVerifiedFalse(String email);

      void deleteByUser(User user);
}
