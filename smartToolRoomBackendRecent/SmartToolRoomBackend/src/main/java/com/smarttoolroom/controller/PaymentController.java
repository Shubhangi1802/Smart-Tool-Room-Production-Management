package com.smarttoolroom.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.Payment;
import com.smarttoolroom.service.PaymentService;

@RestController
@CrossOrigin(origins = "http://localhost:8080")
@RequestMapping("/payment")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;


    // ==========================================
    // MAKE PAYMENT
    // ==========================================

    @PostMapping("/make")
    public int makePayment(
            @RequestBody Payment payment) {

        return paymentService.makePayment(payment);
    }


    // ==========================================
    // VIEW ALL PAYMENTS
    // ==========================================

    @GetMapping("/view")
    public List<Payment> viewPayments() {

        return paymentService.getAllPayments();
    }


    // ==========================================
    // VIEW CUSTOMER PAYMENTS
    // ==========================================

    @GetMapping("/customer/{customerId}")
    public List<Payment> getCustomerPayments(
            @PathVariable int customerId) {

        return paymentService
                .getCustomerPayments(customerId);
    }


    // ==========================================
    // VIEW SINGLE PAYMENT
    // ==========================================

    @GetMapping("/{paymentId}")
    public Payment getPaymentById(
            @PathVariable int paymentId) {

        return paymentService
                .getPaymentById(paymentId);
    }
}