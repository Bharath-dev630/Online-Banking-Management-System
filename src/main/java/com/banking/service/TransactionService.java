package com.banking.service;

import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.banking.entity.Account;
import com.banking.entity.Transaction;
import com.banking.repository.AccountDAO;
import com.banking.repository.TransactionDAO;


@Service
public class TransactionService {

    @Autowired
    private TransactionDAO transactionDAO;

    @Autowired
    private AccountDAO accountDAO;

    public List<Transaction> getTransactions(Long customerId) {

        Account account = accountDAO.findByCustomerId(customerId);

        if (account == null) {
            return Collections.emptyList();
        }

        return transactionDAO.findByAccountId(account.getAccountId());
    }
}