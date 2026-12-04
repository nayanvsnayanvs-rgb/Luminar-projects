package com.flower.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.flower.entity.Customer;
import com.flower.service.CustomerService;

@Controller
public class CustomerController {
	
	@Autowired
	private CustomerService customerService;
	
	@GetMapping("/addCustomer")
	public String addCustomer(Model model) {
		model.addAttribute("customer",new Customer());
		return "customer";
	}
	
	@PostMapping("/saveCustomer")
	public String saveCustomer(@ModelAttribute Customer customer) {
		customerService.saveCustomer(customer);
		return "redirect:/viewCustomers";
		
	}
	
	@GetMapping("/viewCustomers")
	public String viewCustomers(Model model) {
		model.addAttribute("customers",customerService.getAllCustomers());
		return "viewCustomers";
	}
	
}
