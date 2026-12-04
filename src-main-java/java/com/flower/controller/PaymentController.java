package com.flower.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.flower.entity.Payment;
import com.flower.service.PaymentService;
import com.flower.service.SalesMainService;

@Controller
public class PaymentController {

    @Autowired
    private PaymentService paymentService;
    
    @Autowired
    private SalesMainService salesMainService;

    @GetMapping("/addPayment")
    public String addPayment(Model model) {
        model.addAttribute("payment", new Payment());
        model.addAttribute("salesMains", salesMainService.getAllSalesMain());
        return "payment";
    }

    @PostMapping("/savePayment")
    public String savePayment(@ModelAttribute Payment payment) {
        paymentService.savePayment(payment);
        return "redirect:/viewPayments";
    }

    @GetMapping("/viewPayments")
    public String viewPayments(Model model) {
        model.addAttribute("payments", paymentService.getAllPayments());
        return "viewPayments";
    }
}