package com.banking.controller;

import java.math.BigDecimal;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.banking.entity.Account;
import com.banking.service.AccountService;

@Controller
@RequestMapping("/account")
public class AccountController {

    @Autowired
    private AccountService accountService;

    @GetMapping("/dashboard")
    public String dashboard(
            HttpSession session,
            Model model) {

        Long customerId = getCustomerId(session);

        if (customerId == null) {
            return "redirect:/login";
        }

        Account account = accountService.getAccount(customerId);

        if (account == null) {
            model.addAttribute("errorMessage",
                    "Your bank account could not be found.");
            return "error";
        }

        model.addAttribute("account", account);

        return "dashboard";
    }

    @GetMapping("/deposit")
    public String depositPage(HttpSession session) {

        if (getCustomerId(session) == null) {
            return "redirect:/login";
        }

        return "deposit";
    }

    @PostMapping("/deposit")
    public String deposit(
            @RequestParam BigDecimal amount,
            HttpSession session,
            Model model) {

        Long customerId = getCustomerId(session);

        if (customerId == null) {
            return "redirect:/login";
        }

        try {
            accountService.deposit(customerId, amount);

            return "redirect:/account/dashboard";

        } catch (IllegalArgumentException e) {

            model.addAttribute("errorMessage", e.getMessage());

            return "deposit";
        }
    }

    @GetMapping("/withdraw")
    public String withdrawPage(HttpSession session) {

        if (getCustomerId(session) == null) {
            return "redirect:/login";
        }

        return "withdraw";
    }

    @PostMapping("/withdraw")
    public String withdraw(
            @RequestParam BigDecimal amount,
            HttpSession session,
            Model model) {

        Long customerId = getCustomerId(session);

        if (customerId == null) {
            return "redirect:/login";
        }

        try {
            accountService.withdraw(customerId, amount);

            return "redirect:/account/dashboard";

        } catch (IllegalArgumentException |
                 com.banking.exception.InsufficientBalanceException e) {

            model.addAttribute("errorMessage", e.getMessage());

            return "withdraw";
        }
    }

    private Long getCustomerId(HttpSession session) {

        return (Long) session.getAttribute("customerId");
    }
}