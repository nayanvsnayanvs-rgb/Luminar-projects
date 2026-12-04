package com.flower.entity;

import java.math.BigDecimal;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name="sales_sub_item_details")
public class SalesSubItems{

	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private Long id;
	

    @ManyToOne
    @JoinColumn(name = "flower_id")
    private FlowerName flowerName;

	
	@Column(name = "flower_quantity")
	private BigDecimal quantity;
	
	@Column(name="flower_rate")
	private double rate;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public FlowerName getFlowerName() {
		return flowerName;
	}

	public void setFlowerName(FlowerName flowerName) {
		this.flowerName = flowerName;
	}

	public BigDecimal getQuantity() {
		return quantity;
	}

	public void setQuantity(BigDecimal quantity) {
		this.quantity = quantity;
	}

	public double getRate() {
		return rate;
	}

	public void setRate(double rate) {
		this.rate = rate;
	}

	
	
}