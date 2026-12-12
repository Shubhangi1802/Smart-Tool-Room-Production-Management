package com.smarttoolroom.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.PaymentDAO;
import com.smarttoolroom.model.Payment;

@Service
public class PaymentService {

    @Autowired
    private PaymentDAO paymentDAO;


    // Make Payment
    public int makePayment(Payment payment) {

        return paymentDAO.makePayment(payment);
    }


    // Get Payment By ID
    public Payment getPaymentById(int paymentId) {

        return paymentDAO.getPaymentById(paymentId);
    }


    // Get All Payments
    public List<Payment> getAllPayments() {

        return paymentDAO.getAllPayments();
    }


    // Get Customer Payments
    public List<Payment> getCustomerPayments(int customerId) {

        return paymentDAO.getCustomerPayments(customerId);
    }
}