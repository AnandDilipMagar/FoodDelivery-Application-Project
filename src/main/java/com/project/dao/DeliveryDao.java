package com.project.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.project.model.DeliveryLocation;

@Repository
public interface DeliveryDao extends JpaRepository<DeliveryLocation, Integer> {
    DeliveryLocation findByOrderId(int orderId);
}