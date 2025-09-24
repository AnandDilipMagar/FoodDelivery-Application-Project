package com.project.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import com.project.model.MenuItem;
import java.util.List;

public interface MenuItemDao extends JpaRepository<MenuItem, Long> {
    List<MenuItem> findByRestaurantId(Long restaurantId);
}