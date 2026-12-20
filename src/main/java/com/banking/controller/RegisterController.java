package com.banking.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.banking.entity.Customer;
import com.banking.service.CustomerService;

@Controller
public class RegisterController {

    @Autowired
    private CustomerService customerService;

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(
            @ModelAttribute Customer customer,
            Model model) {

        try {
            customerService.register(customer);

            model.addAttribute("successMessage",
                    "Registration successful. Please log in.");

            return "login";

        } catch (IllegalArgumentException e) {

            model.addAttribute("errorMessage", e.getMessage());

            return "register";
        }
    }
}