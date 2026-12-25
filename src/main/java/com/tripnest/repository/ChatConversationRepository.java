package com.tripnest.repository;

import com.tripnest.entity.ChatConversation;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;
import java.util.UUID;

public interface ChatConversationRepository
        extends JpaRepository<ChatConversation, UUID> {

    Optional<ChatConversation> findByTripTripId(UUID tripId);

    Optional<ChatConversation> findByUserUserId(UUID userId);
}