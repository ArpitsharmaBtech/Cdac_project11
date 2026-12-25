
package com.tripnest.repository;

import com.tripnest.entity.TravelOption;
import com.tripnest.enums.TravelCategory;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface TravelOptionRepository
        extends JpaRepository<TravelOption, UUID> {

    List<TravelOption> findByCategory(TravelCategory category);

    List<TravelOption> findByIsActiveTrue();
}
