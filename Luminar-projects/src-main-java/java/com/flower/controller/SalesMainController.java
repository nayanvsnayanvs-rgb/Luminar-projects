package com.flower.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.flower.entity.SalesMain;
import com.flower.service.CustomerService;
import com.flower.service.SalesMainService;

@Controller
public class SalesMainController {

	@Autowired
	private SalesMainService salesMainService;
	@Autowired
	private CustomerService customerService;
	
	@GetMapping("/addSalesMain")
    public String addSalesMain(Model model) {
        model.addAttribute("salesMain", new SalesMain());
        model.addAttribute("customers", customerService.getAllCustomers());
        return "salesMain";
    }

    @PostMapping("/saveSalesMain")
    public String saveSalesMain(@ModelAttribute SalesMain salesMain) {
        salesMainService.saveSalesMain(salesMain);
        return "redirect:/viewSalesMain";
    }

    @GetMapping("/viewSalesMain")
    public String viewSalesMain(Model model) {
        model.addAttribute("salesMains",
                salesMainService.getAllSalesMain());
        return "viewSalesMain";
    }
}

