package com.banking.repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

import org.springframework.stereotype.Repository;

import com.banking.entity.Customer;

@Repository
public class CustomerDAO {

    @PersistenceContext
    private EntityManager em;

    public void save(Customer customer) {
        em.persist(customer);
    }

    public Customer findByEmail(String email) {

        try {
            return em.createQuery(
                    "SELECT c FROM Customer c WHERE c.email = :email",
                    Customer.class)
                    .setParameter("email", email)
                    .getSingleResult();

        } catch (javax.persistence.NoResultException e) {
            return null;
        }
    }

    public Customer findById(Long customerId) {
        return em.find(Customer.class, customerId);
    }
}
