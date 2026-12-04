package com.flower.service;

import java.util.List;

import com.flower.entity.Payment;

public interface PaymentService {
	
	public void savePayment(Payment payment);
	
	List<Payment> getAllPayments();

}
