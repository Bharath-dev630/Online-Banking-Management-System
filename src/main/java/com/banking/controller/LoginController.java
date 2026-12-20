package com.banking.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.banking.entity.Customer;
import com.banking.service.CustomerService;

@Controller
public class LoginController {

    @Autowired
    private CustomerService customerService;

    @GetMapping("/")
    public String home() {
        return "redirect:/login";
    }

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String email, @RequestParam String password, HttpSession session, Model model) {

        Customer customer = customerService.login(email, password);

        if (customer == null) {
            model.addAttribute("errorMessage", "Invalid email or password.");
            return "login";
        }

        session.setAttribute("customerId", customer.getCustomerId());
        session.setAttribute("customerName", customer.getFullName());

        return "redirect:/account/dashboard";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }
}