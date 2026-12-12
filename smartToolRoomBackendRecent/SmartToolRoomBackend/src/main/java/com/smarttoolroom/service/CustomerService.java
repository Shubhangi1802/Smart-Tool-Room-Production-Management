package com.smarttoolroom.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.CustomerDAO;
import com.smarttoolroom.model.Customer;

@Service
public class CustomerService {

    @Autowired
    private CustomerDAO customerDAO;

    public int addCustomer(Customer customer) {
        return customerDAO.addCustomer(customer);
    }

    public List<Customer> viewCustomer() {
        return customerDAO.viewCustomer();
    }

    public Customer searchCustomer(int id) {
        return customerDAO.searchCustomer(id);
    }

    public int editCustomer(Customer customer) {
        return customerDAO.editCustomer(customer);
    }

    public int deleteCustomer(int id) {
        return customerDAO.deleteCustomer(id);
    }

    public Customer getCustomerByUserId(int userId) {
        return customerDAO.getCustomerByUserId(userId);
    }

    public int countCustomer() {
        return customerDAO.countCustomer();
    }

    public int countOrdersByCustomer(int customerId) {
        return customerDAO.countOrdersByCustomer(customerId);
    }

    public int countActiveJobs(int customerId) {
        return customerDAO.countActiveJobs(customerId);
    }

    public int countCompletedJobs(int customerId) {
        return customerDAO.countCompletedJobs(customerId);
    }

    public Map<String, Object> getPaymentSummary(int customerId) {
        return customerDAO.getPaymentSummary(customerId);
    }
}