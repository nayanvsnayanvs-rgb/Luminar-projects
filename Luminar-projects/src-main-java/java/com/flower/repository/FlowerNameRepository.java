package com.flower.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.flower.entity.FlowerName;

public interface FlowerNameRepository extends JpaRepository<FlowerName, Long> {

}
