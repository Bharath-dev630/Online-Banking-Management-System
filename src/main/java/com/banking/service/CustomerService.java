package com.banking.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.banking.config.PasswordUtil;
import com.banking.entity.Customer;
import com.banking.repository.CustomerDAO;


@Service
public class CustomerService {

    @Autowired
    private CustomerDAO customerDAO;

    @Autowired
    private AccountService accountService;

    @Transactional
    public void register(Customer customer) {

        if (customerDAO.findByEmail(customer.getEmail()) != null) {
            throw new IllegalArgumentException(
                    "Email is already registered.");
        }

        customer.setPassword(
                PasswordUtil.hashPassword(customer.getPassword()));

        customerDAO.save(customer);

        // Automatically create a bank account after registration.
        accountService.createAccount(customer);
    }

    public Customer login(String email, String password) {

        Customer customer = customerDAO.findByEmail(email);

        if (customer == null) {
            return null;
        }

        boolean valid = PasswordUtil.checkPassword(
                password, customer.getPassword());

        return valid ? customer : null;
    }

    public Customer findCustomer(Long customerId) {
        return customerDAO.findById(customerId);
    }
}