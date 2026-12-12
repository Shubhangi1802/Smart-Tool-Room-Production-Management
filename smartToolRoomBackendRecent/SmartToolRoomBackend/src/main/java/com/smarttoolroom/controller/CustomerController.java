
package com.smarttoolroom.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

import com.smarttoolroom.model.Customer;
import com.smarttoolroom.service.CustomerService;

@CrossOrigin(origins = "http://localhost:8080")
@RestController
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    // Add Customer
    @PostMapping("/customer/add")
    public String addCustomer(@RequestBody Customer customer) {

        if (customer.getName() == null
                || !customer.getName().matches("^[A-Za-z ]+$")) {
            return "Invalid Customer Name";
        }

        if (customer.getMobile() == null
                || !customer.getMobile().matches("\\d{10}")) {
            return "Mobile Number must be exactly 10 digits";
        }

        if (customer.getEmail() == null
                || !customer.getEmail()
                        .matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            return "Invalid Email Address";
        }

        int result = customerService.addCustomer(customer);

        if (result > 0) {
            return "Customer Added Successfully";
        } else {
            return "Customer Not Added";
        }
    }

    // View All Customers
    @GetMapping("/customer/view")
    public List<Customer> viewCustomer() {
        return customerService.viewCustomer();
    }

    // Edit Customer
    @PutMapping("/customer/edit")
    public String editCustomer(@RequestBody Customer customer) {

        int result = customerService.editCustomer(customer);

        if (result > 0) {
            return "Customer Updated Successfully";
        } else {
            return "Customer Not Updated";
        }
    }

    // Delete Customer
    @DeleteMapping("/customer/delete/{id}")
    public String deleteCustomer(@PathVariable int id) {

        int result = customerService.deleteCustomer(id);

        if (result > 0) {
            return "Customer Deleted Successfully";
        }

        return "Customer Not Found";
    }

    // Get Customer By User ID
    @GetMapping("/customer/user/{userId}")
    public Customer getCustomerByUserId(@PathVariable int userId) {

        Customer customer = customerService.getCustomerByUserId(userId);

        if (customer == null) {
            throw new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Customer not found for user ID: " + userId
            );
        }

        return customer;
    }

    // Count Orders By Customer
    @GetMapping("/customer/orders/count/{customerId}")
    public int countOrdersByCustomer(@PathVariable int customerId) {
        return customerService.countOrdersByCustomer(customerId);
    }

    // Count Total Customers
    @GetMapping("/customer/count")
    public int countCustomer() {
        return customerService.countCustomer();
    }

    // Count Active Jobs
    @GetMapping("/customer/jobs/active/{customerId}")
    public int countActiveJobs(@PathVariable int customerId) {
        return customerService.countActiveJobs(customerId);
    }

    // Count Completed Jobs
    @GetMapping("/customer/jobs/completed/{customerId}")
    public int countCompletedJobs(@PathVariable int customerId) {
        return customerService.countCompletedJobs(customerId);
    }

    // Customer Payment Summary
    @GetMapping("/customer/payment/summary/{customerId}")
    public Map<String, Object> getPaymentSummary(
            @PathVariable int customerId) {

        return customerService.getPaymentSummary(customerId);
    }
}
