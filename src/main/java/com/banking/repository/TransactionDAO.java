package com.banking.repository;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

import org.springframework.stereotype.Repository;

import com.banking.entity.Transaction;

@Repository
public class TransactionDAO {

    @PersistenceContext
    private EntityManager em;

    public void save(Transaction transaction) {
        em.persist(transaction);
    }

    public List<Transaction> findByAccountId(Long accountId) {

        return em.createQuery(
                "SELECT t FROM Transaction t " +
                "WHERE t.account.accountId = :id " +
                "ORDER BY t.transactionDate DESC",
                Transaction.class)
                .setParameter("id", accountId)
                .getResultList();
    }
}
