package com.banking.repository;

import javax.persistence.EntityManager;
import javax.persistence.LockModeType;
import javax.persistence.PersistenceContext;

import org.springframework.stereotype.Repository;

import com.banking.entity.Account;

@Repository
public class AccountDAO {

    @PersistenceContext
    private EntityManager em;

    public void save(Account account) {
        em.persist(account);
    }

    public Account findByCustomerId(Long customerId) {

        try {
            return em.createQuery(
                    "SELECT a FROM Account a WHERE a.customer.customerId = :id",
                    Account.class)
                    .setParameter("id", customerId)
                    .getSingleResult();

        } catch (javax.persistence.NoResultException e) {
            return null;
        }
    }

    public Account findByCustomerIdForUpdate(Long customerId) {

        try {
            return em.createQuery(
                    "SELECT a FROM Account a WHERE a.customer.customerId = :id",
                    Account.class)
                    .setParameter("id", customerId)
                    .setLockMode(LockModeType.PESSIMISTIC_WRITE)
                    .getSingleResult();

        } catch (javax.persistence.NoResultException e) {
            return null;
        }
    }
}
