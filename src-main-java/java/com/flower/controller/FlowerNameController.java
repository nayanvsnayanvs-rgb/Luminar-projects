package com.flower.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;


import com.flower.entity.FlowerName;
import com.flower.service.FlowerNameService;

@Controller
public class FlowerNameController {
	
	@Autowired
	private FlowerNameService flowerNameService;
	@GetMapping("/addFlowerName")
	public String addFlowerName(Model model) {
	    model.addAttribute("flower", new FlowerName());
	    return "flowerName";
	}

	@PostMapping("/saveFlowerName")
	public String saveFlowerName(@ModelAttribute("flower") FlowerName flowerName) {
	    flowerNameService.saveFlowerName(flowerName);
	    return "redirect:/viewFlowerNames";
	}
	@GetMapping("/viewFlowerNames")
	public String viewCustomers(Model model) {
		model.addAttribute("flowerNames",flowerNameService.getAllFlowerNames());
		return "viewFlowerNames";
	}

}
