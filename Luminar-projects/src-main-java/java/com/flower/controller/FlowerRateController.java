package com.flower.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.flower.entity.FlowerRate;
import com.flower.service.FlowerNameService;
import com.flower.service.FlowerRateService;

@Controller
public class FlowerRateController {
	
	@Autowired
	private FlowerRateService flowerRateService;
	
	@Autowired
	private FlowerNameService flowerNameService;
	
	@GetMapping("/addFlowerRate")
	public String addFlowerRate(Model model) {
		model.addAttribute("flowerRate",new FlowerRate());
		
		 model.addAttribute("flowerNames",
		            flowerNameService.getAllFlowerNames());

		return "flowerRate";
	}
	
	@PostMapping("/saveFlowerRate")
	public String saveFlowerRate(@ModelAttribute FlowerRate flowerRate) {
	    flowerRateService.saveFlowerRate(flowerRate);
	    return "redirect:/viewFlowerRates";
	}
	
	@GetMapping("/viewFlowerRates")
	public String viewCustomers(Model model) {
		model.addAttribute("flowerRates",flowerRateService.getAllFlowerRates());
		return "viewFlowerRates";
	}

}

	
	

