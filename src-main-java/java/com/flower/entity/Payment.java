package com.flower.entity;

import java.util.Date;

import org.springframework.format.annotation.DateTimeFormat;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name="payment")
public class Payment{

	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	
	private Long id;
	

    @ManyToOne
    @JoinColumn(name = "sale_id")
    private SalesMain salesMain;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column(name="payment_date")
	private Date date;
	
	@Column(name="payment_mode")
	private String mode;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public SalesMain getSalesMain() {
		return salesMain;
	}

	public void setSalesMain(SalesMain salesMain) {
		this.salesMain = salesMain;
	}

	public Date getDate() {
		return date;
	}

	public void setDate(Date date) {
		this.date = date;
	}

	public String getMode() {
		return mode;
	}

	public void setMode(String mode) {
		this.mode = mode;
	}
	
	
}