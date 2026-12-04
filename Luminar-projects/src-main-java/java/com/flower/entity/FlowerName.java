package com.flower.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="flowername")
public class FlowerName {

	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	
	@Column(name="flower_id")
	private Long id;
	
	@Column(name="flower_name")
	private String flowerName;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getFlowerName() {
		return flowerName;
	}

	public void setFlowerName(String flowerName) {
		this.flowerName = flowerName;
	}
	
	
	
}
