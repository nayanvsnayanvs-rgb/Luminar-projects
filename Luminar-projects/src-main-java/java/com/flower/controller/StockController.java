package com.flower.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.flower.entity.Stock;
import com.flower.service.FlowerNameService;
import com.flower.service.StockService;

@Controller
public class StockController {
	@Autowired
	private StockService stockService;
	@Autowired
	private FlowerNameService flowerNameService;
	
	@GetMapping("/addStock")
	public String addStock(Model model) {
		model.addAttribute("stock",new Stock());
		
		 model.addAttribute("flowerNames",
		            flowerNameService.getAllFlowerNames());

		return "stock";
	}
	
	@PostMapping("/saveStock")
	public String saveStock(@ModelAttribute Stock stock) {
	    stockService.saveStock(stock);
	    return "redirect:/viewStocks";
	}
	
	@GetMapping("/viewStocks")
	public String viewStocks(Model model) {
		model.addAttribute("stocks",stockService.getAllStocks());
		return "viewStocks";
	}

}

	
