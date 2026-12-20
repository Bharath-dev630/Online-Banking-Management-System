package com.banking.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.banking.service.TransactionService;

@Controller
@RequestMapping("/transactions")
public class TransactionController {

    @Autowired
    private TransactionService transactionService;

    @GetMapping
    public String transactions(
            HttpSession session,
            Model model) {

        Long customerId =
                (Long) session.getAttribute("customerId");

        if (customerId == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "transactions",
                transactionService.getTransactions(customerId));

        return "transactions";
    }
}