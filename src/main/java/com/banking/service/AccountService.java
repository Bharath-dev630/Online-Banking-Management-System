package com.banking.service;

import java.math.BigDecimal;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.banking.entity.Account;
import com.banking.entity.Customer;
import com.banking.entity.Transaction;
import com.banking.exception.InsufficientBalanceException;
import com.banking.repository.AccountDAO;
import com.banking.repository.TransactionDAO;


@Service
public class AccountService {

    @Autowired
    private AccountDAO accountDAO;

    @Autowired
    private TransactionDAO transactionDAO;

    @Transactional
    public void createAccount(Customer customer) {

        Account account = new Account();

        account.setAccountNumber(generateAccountNumber());
        account.setBalance(BigDecimal.ZERO);
        account.setAccountType("SAVINGS");
        account.setStatus("ACTIVE");
        account.setCustomer(customer);

        accountDAO.save(account);
    }

    private String generateAccountNumber() {

        // 12-digit account number for this learning project.
        long number = 100000000000L
                + Math.abs(UUID.randomUUID().getMostSignificantBits()
                % 900000000000L);

        return String.valueOf(number);
    }

    public Account getAccount(Long customerId) {
        return accountDAO.findByCustomerId(customerId);
    }

    @Transactional
    public void deposit(Long customerId, BigDecimal amount) {

        validateAmount(amount);

        Account account =
                accountDAO.findByCustomerIdForUpdate(customerId);

        validateAccount(account);

        BigDecimal newBalance = account.getBalance().add(amount);

        account.setBalance(newBalance);

        saveTransaction(
                account, "DEPOSIT", amount, newBalance,
                "Money deposited");
    }

    @Transactional
    public void withdraw(Long customerId, BigDecimal amount) {

        validateAmount(amount);

        Account account =
                accountDAO.findByCustomerIdForUpdate(customerId);

        validateAccount(account);

        if (account.getBalance().compareTo(amount) < 0) {
            throw new InsufficientBalanceException(
                    "Insufficient balance. Available balance: "
                    + account.getBalance());
        }

        BigDecimal newBalance = account.getBalance().subtract(amount);

        account.setBalance(newBalance);

        saveTransaction(
                account, "WITHDRAWAL", amount, newBalance,
                "Money withdrawn");
    }

    private void validateAmount(BigDecimal amount) {

        if (amount == null ||
                amount.compareTo(BigDecimal.ZERO) <= 0 ||
                amount.scale() > 2) {

            throw new IllegalArgumentException(
                    "Enter a valid positive amount with at most two decimal places.");
        }
    }

    private void validateAccount(Account account) {

        if (account == null || !"ACTIVE".equals(account.getStatus())) {
            throw new IllegalArgumentException(
                    "Account not found or inactive.");
        }
    }

    private void saveTransaction(
            Account account,
            String type,
            BigDecimal amount,
            BigDecimal balance,
            String description) {

        Transaction transaction = new Transaction();

        transaction.setAccount(account);
        transaction.setTransactionType(type);
        transaction.setAmount(amount);
        transaction.setBalanceAfter(balance);
        transaction.setDescription(description);

        transactionDAO.save(transaction);
    }
}