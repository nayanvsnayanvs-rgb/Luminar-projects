package com.flower.service;

import java.util.List;

import com.flower.entity.Customer;

public interface CustomerService {
	
	public void saveCustomer(Customer customer);
	
	List<Customer> getAllCustomers();
	

}
