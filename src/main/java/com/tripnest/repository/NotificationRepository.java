package com.tripnest.repository;

import com.tripnest.entity.Notification;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface NotificationRepository
        extends JpaRepository<Notification, UUID> {

    List<Notification> findByUserUserIdOrderByCreatedAtDesc(UUID userId);

    List<Notification> findByUserUserIdAndIsReadFalse(UUID userId);

    long countByUserUserIdAndIsReadFalse(UUID userId);
}