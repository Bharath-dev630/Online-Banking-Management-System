package com.banking.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(InsufficientBalanceException.class)
    public String handleInsufficientBalance(
            InsufficientBalanceException ex, Model model) {

        model.addAttribute("errorMessage", ex.getMessage());

        return "withdraw";
    }

    @ExceptionHandler(Exception.class)
    public String handleGeneralException(Exception ex, Model model) {

        model.addAttribute("errorMessage",
                "Something went wrong. Please try again.");

        return "error";
    }
}