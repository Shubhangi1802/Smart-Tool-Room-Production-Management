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
@CrossOrigin(
    origins = "http://localhost:8080",
    allowCredentials = "true"
)
public class CustomerDashboardController {

    private final JdbcTemplate jdbcTemplate;

    public CustomerDashboardController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @GetMapping("/dashboard")
    public ResponseEntity<Map<String, Object>> dashboard(
            HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        // Verify the logged-in Customer session.
        if (session == null
                || !"CUSTOMER".equalsIgnoreCase(
                    String.valueOf(session.getAttribute("role")))) {

            return error(
                HttpStatus.UNAUTHORIZED,
                "Customer session not found. Please login again."
            );
        }

        Object sessionUserId = session.getAttribute("user_id");

        if (sessionUserId == null) {
            sessionUserId = session.getAttribute("userId");
        }

        if (sessionUserId == null) {
            return error(
                HttpStatus.UNAUTHORIZED,
                "Customer user ID is missing from the session."
            );
        }

        try {
            long userId = Long.parseLong(
                String.valueOf(sessionUserId)
            );

            // Load the profile linked to the authenticated user.
            Map<String, Object> customer;

            try {
                customer = jdbcTemplate.queryForMap(
                    "SELECT c.customer_id, c.user_id, c.name, "
                    + "c.mobile, c.email, u.username "
                    + "FROM customer c "
                    + "INNER JOIN users u ON u.user_id = c.user_id "
                    + "WHERE c.user_id = ? LIMIT 1",
                    userId
                );
            } catch (EmptyResultDataAccessException ex) {
                return error(
                    HttpStatus.NOT_FOUND,
                    "Customer profile is not linked to this account."
                );
            }

            Object customerIdValue = customer.get("customer_id");
            int customerId = Integer.parseInt(
                String.valueOf(customerIdValue)
            );

            // Only this customer's job orders are returned.
            List<Map<String, Object>> orders =
                jdbcTemplate.queryForList(
                    "SELECT job_id, job_name, quantity, "
                    + "order_date, start_date, complete_date, status "
                    + "FROM job_order "
                    + "WHERE customer_id = ? "
                    + "ORDER BY job_id DESC",
                    customerId
                );

            int totalOrders = count(
                "SELECT COUNT(*) FROM job_order WHERE customer_id = ?",
                customerId
            );

            int completedJobs = count(
                "SELECT COUNT(*) FROM job_order "
                + "WHERE customer_id = ? "
                + "AND UPPER(TRIM(status)) = 'COMPLETED'",
                customerId
            );

            int activeJobs = count(
                "SELECT COUNT(*) FROM job_order "
                + "WHERE customer_id = ? "
                + "AND LOWER(REPLACE(TRIM(COALESCE(status, '')), "
                + "'_', ' ')) = 'in progress'",
                customerId
            );

            int pendingJobs = count(
                "SELECT COUNT(*) FROM job_order "
                + "WHERE customer_id = ? "
                + "AND LOWER(TRIM(COALESCE(status, ''))) "
                + "IN ('pending', 'assigned')",
                customerId
            );

            Map<String, Object> stats = new LinkedHashMap<>();
            stats.put("totalOrders", totalOrders);
            stats.put("activeJobs", activeJobs);
            stats.put("completedJobs", completedJobs);
            stats.put("pendingJobs", pendingJobs);

            Map<String, Object> result = new LinkedHashMap<>();
            result.put("success", true);
            result.put("customer", customer);
            result.put("stats", stats);
            result.put("orders", orders);

            return ResponseEntity.ok(result);

        } catch (NumberFormatException ex) {
            return error(
                HttpStatus.INTERNAL_SERVER_ERROR,
                "Invalid customer ID in session."
            );
        } catch (Exception ex) {
            ex.printStackTrace();

            return error(
                HttpStatus.INTERNAL_SERVER_ERROR,
                "Unable to load customer dashboard."
            );
        }
    }

    private int count(String sql, int customerId) {
        Integer result = jdbcTemplate.queryForObject(
            sql, Integer.class, customerId
        );

        return result == null ? 0 : result;
    }

    private ResponseEntity<Map<String, Object>> error(
            HttpStatus status, String message) {

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", false);
        result.put("message", message);

        return ResponseEntity.status(status).body(result);
    }
}