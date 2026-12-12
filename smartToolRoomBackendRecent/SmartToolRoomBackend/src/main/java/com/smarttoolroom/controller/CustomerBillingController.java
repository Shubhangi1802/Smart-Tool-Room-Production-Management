package com.smarttoolroom.controller;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/customer")
@CrossOrigin(origins = "http://localhost:8080", allowCredentials = "true")
public class CustomerBillingController {

    private final JdbcTemplate jdbcTemplate;

    public CustomerBillingController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private Object getSessionValue(HttpSession session, String... keys) {
        for (String key : keys) {
            Object value = session.getAttribute(key);
            if (value != null && !String.valueOf(value).isBlank()) {
                return value;
            }
        }
        return null;
    }

    private Long parseLong(Object value) {
        if (value == null) return null;
        try {
            if (value instanceof Number) return ((Number) value).longValue();
            return Long.parseLong(String.valueOf(value).trim());
        } catch (NumberFormatException ex) {
            return null;
        }
    }

    private Long getLoggedInCustomerId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return null;

        Object roleValue = session.getAttribute("role");
        if (roleValue == null || !"CUSTOMER".equalsIgnoreCase(String.valueOf(roleValue))) {
            return null;
        }

        Object userValue = getSessionValue(session,
            "user_id", "userId", "customerUserId", "loggedInUserId");
        Long userId = parseLong(userValue);

        if (userId != null) {
            try {
                return jdbcTemplate.queryForObject(
                    "SELECT customer_id FROM customer WHERE user_id = ?",
                    Long.class,
                    userId
                );
            } catch (EmptyResultDataAccessException ex) {
                return null;
            }
        }

        // Support applications that store the resolved customer_id in the session.
        Long customerId = parseLong(getSessionValue(session, "customer_id", "customerId"));
        if (customerId != null) {
            try {
                return jdbcTemplate.queryForObject(
                    "SELECT customer_id FROM customer WHERE customer_id = ?",
                    Long.class,
                    customerId
                );
            } catch (EmptyResultDataAccessException ex) {
                return null;
            }
        }
        return null;
    }

    @GetMapping("/invoices")
    public ResponseEntity<Map<String, Object>> getCustomerInvoices(
            HttpServletRequest request) {

        Long customerId = getLoggedInCustomerId(request);
        if (customerId == null) {
            return error(HttpStatus.UNAUTHORIZED,
                "Customer session not found. Please login again.");
        }

        try {
            String sql =
                "SELECT i.invoice_id, i.job_id, jo.job_name, " +
                "i.amount AS invoice_amount, " +
                "COALESCE(SUM(p.amount), 0) AS amount_paid, " +
                "GREATEST(i.amount - COALESCE(SUM(p.amount), 0), 0) AS amount_due, " +
                "CASE " +
                "WHEN COALESCE(SUM(p.amount), 0) >= i.amount THEN 'PAID' " +
                "WHEN COALESCE(SUM(p.amount), 0) > 0 THEN 'PARTIALLY PAID' " +
                "ELSE 'UNPAID' END AS invoice_status " +
                "FROM invoice i " +
                "JOIN job_order jo ON jo.job_id = i.job_id " +
                "LEFT JOIN payment p ON p.invoice_id = i.invoice_id " +
                "WHERE jo.customer_id = ? " +
                "GROUP BY i.invoice_id, i.job_id, jo.job_name, i.amount " +
                "ORDER BY i.invoice_id DESC";

            List<Map<String, Object>> invoices = jdbcTemplate.queryForList(sql, customerId);
            Map<String, Object> result = new LinkedHashMap<>();
            result.put("success", true);
            result.put("invoices", invoices);
            return ResponseEntity.ok(result);

        } catch (Exception ex) {
            ex.printStackTrace();
            return error(HttpStatus.INTERNAL_SERVER_ERROR,
                "Unable to load invoices. Confirm invoice, payment, and job_order table columns.");
        }
    }

    @GetMapping("/payments")
    public ResponseEntity<Map<String, Object>> getCustomerPayments(
            HttpServletRequest request) {

        Long customerId = getLoggedInCustomerId(request);
        if (customerId == null) {
            return error(HttpStatus.UNAUTHORIZED,
                "Customer session not found. Please login again.");
        }

        try {
            String sql =
                "SELECT p.payment_id, p.invoice_id, i.job_id, jo.job_name, " +
                "p.amount AS payment_amount, i.amount AS invoice_amount " +
                "FROM payment p " +
                "JOIN invoice i ON i.invoice_id = p.invoice_id " +
                "JOIN job_order jo ON jo.job_id = i.job_id " +
                "WHERE jo.customer_id = ? " +
                "ORDER BY p.payment_id DESC";

            List<Map<String, Object>> payments = jdbcTemplate.queryForList(sql, customerId);
            Map<String, Object> result = new LinkedHashMap<>();
            result.put("success", true);
            result.put("payments", payments);
            return ResponseEntity.ok(result);

        } catch (Exception ex) {
            ex.printStackTrace();
            return error(HttpStatus.INTERNAL_SERVER_ERROR,
                "Unable to load payments. Confirm payment, invoice, and job_order table columns.");
        }
    }

    private ResponseEntity<Map<String, Object>> error(
            HttpStatus status, String message) {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("success", false);
        body.put("message", message);
        return ResponseEntity.status(status).body(body);
    }
}
