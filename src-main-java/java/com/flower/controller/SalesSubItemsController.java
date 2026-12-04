
package com.flower.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.flower.entity.SalesSubItems;
import com.flower.service.FlowerNameService;
import com.flower.service.SalesSubItemsService;

@Controller
public class SalesSubItemsController {

    @Autowired
    private SalesSubItemsService salesSubItemsService;
    
    @Autowired
    private FlowerNameService flowerNameService;

    @GetMapping("/addSalesSubItems")
    public String addSalesSubItems(Model model) {
        model.addAttribute("salesSubItems", new SalesSubItems());
        model.addAttribute("flowerNames",
                flowerNameService.getAllFlowerNames());
        return "salesSubItems";
    }
    @PostMapping("/saveSalesSubItems")
    public String saveSalesSubItems(
            @ModelAttribute SalesSubItems salesSubItems) {
        salesSubItemsService.saveSalesSubItems(salesSubItems);
        return "redirect:/viewSalesSubItems";
    }

    @GetMapping("/viewSalesSubItems")
    public String viewSalesSubItems(Model model) {
        model.addAttribute("salesSubItems",
                salesSubItemsService.getAllSalesSubItems());
        return "viewSalesSubItems";
    }
}
