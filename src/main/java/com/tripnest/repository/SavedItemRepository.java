package com.tripnest.repository;

import com.tripnest.entity.SavedItem;
import com.tripnest.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface SavedItemRepository extends JpaRepository<SavedItem, UUID> {

    List<SavedItem> findByUser(User user);

    List<SavedItem> findByUserUserId(UUID userId);

    void deleteByUserUserIdAndTravelOptionOptionId(UUID userId, UUID optionId);
}