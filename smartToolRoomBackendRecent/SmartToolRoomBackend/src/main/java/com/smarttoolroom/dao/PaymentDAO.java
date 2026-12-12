package com.smarttoolroom.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.smarttoolroom.model.Payment;

@Repository
public class PaymentDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    // ==========================================
    // MAKE PAYMENT
    // ==========================================

    public int makePayment(Payment payment) {

        String sql =
            "INSERT INTO payment(invoice_id, amount) " +
            "VALUES(?, ?)";

        return jdbcTemplate.update(
            sql,
            payment.getInvoiceId(),
            payment.getAmount()
        );
    }


    // ==========================================
    // GET PAYMENT BY ID
    // ==========================================

    public Payment getPaymentById(int paymentId) {

        String sql =
            "SELECT payment_id, invoice_id, amount " +
            "FROM payment " +
            "WHERE payment_id = ?";

        return jdbcTemplate.queryForObject(
            sql,
            (rs, rowNum) -> {

                Payment payment = new Payment();

                payment.setPaymentId(
                    rs.getInt("payment_id")
                );

                payment.setInvoiceId(
                    rs.getInt("invoice_id")
                );

                payment.setAmount(
                    rs.getDouble("amount")
                );

                return payment;
            },
            paymentId
        );
    }


    // ==========================================
    // GET ALL PAYMENTS
    // ==========================================

    public List<Payment> getAllPayments() {

        String sql =
            "SELECT payment_id, invoice_id, amount " +
            "FROM payment " +
            "ORDER BY payment_id DESC";

        return jdbcTemplate.query(
            sql,
            (rs, rowNum) -> {

                Payment payment = new Payment();

                payment.setPaymentId(
                    rs.getInt("payment_id")
                );

                payment.setInvoiceId(
                    rs.getInt("invoice_id")
                );

                payment.setAmount(
                    rs.getDouble("amount")
                );

                return payment;
            }
        );
    }


    // ==========================================
    // GET CUSTOMER PAYMENTS
    // ==========================================

    public List<Payment> getCustomerPayments(int customerId) {

        String sql =
            "SELECT p.payment_id, " +
            "p.invoice_id, " +
            "p.amount " +
            "FROM payment p " +
            "INNER JOIN invoice i " +
            "ON p.invoice_id = i.invoice_id " +
            "INNER JOIN job_order j " +
            "ON i.job_id = j.job_id " +
            "WHERE j.customer_id = ? " +
            "ORDER BY p.payment_id DESC";

        return jdbcTemplate.query(
            sql,
            (rs, rowNum) -> {

                Payment payment = new Payment();

                payment.setPaymentId(
                    rs.getInt("payment_id")
                );

                payment.setInvoiceId(
                    rs.getInt("invoice_id")
                );

                payment.setAmount(
                    rs.getDouble("amount")
                );

                return payment;
            },
            customerId
        );
    }
}