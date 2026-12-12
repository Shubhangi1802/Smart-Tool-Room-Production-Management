package com.smarttoolroom.dao;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.smarttoolroom.model.Customer;

@Repository
public class CustomerDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // =====================================================
    // ADD CUSTOMER
    // =====================================================
    public int addCustomer(Customer customer) {

        String sql =
                "INSERT INTO customer(name, mobile, email) VALUES(?,?,?)";

        return jdbcTemplate.update(
                sql,
                customer.getName(),
                customer.getMobile(),
                customer.getEmail()
        );
    }

    // =====================================================
    // VIEW CUSTOMER
    // =====================================================
    public List<Customer> viewCustomer() {

        String sql = "SELECT * FROM customer";

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(Customer.class)
        );
    }

    // =====================================================
    // SEARCH CUSTOMER
    // =====================================================
    public Customer searchCustomer(int id) {

        String sql =
                "SELECT * FROM customer WHERE customer_id=?";

        return jdbcTemplate.queryForObject(
                sql,
                new BeanPropertyRowMapper<>(Customer.class),
                id
        );
    }

    // =====================================================
    // EDIT CUSTOMER
    // =====================================================
    public int editCustomer(Customer customer) {

        String sql =
                "UPDATE customer SET name=?, mobile=?, email=? " +
                "WHERE customer_id=?";

        return jdbcTemplate.update(
                sql,
                customer.getName(),
                customer.getMobile(),
                customer.getEmail(),
                customer.getCustomer_id()
        );
    }

    // =====================================================
    // DELETE CUSTOMER + RELATED DATA
    // =====================================================
    @Transactional
    public int deleteCustomer(int id) {

        // 1. Delete payments related to customer's invoices
        String deletePaymentSql = """
            DELETE p
            FROM payment p
            INNER JOIN invoice i ON p.invoice_id = i.invoice_id
            INNER JOIN job_order j ON i.job_id = j.job_id
            WHERE j.customer_id = ?
            """;

        jdbcTemplate.update(deletePaymentSql, id);


        // 2. Delete invoices related to customer's jobs
        String deleteInvoiceSql = """
            DELETE i
            FROM invoice i
            INNER JOIN job_order j ON i.job_id = j.job_id
            WHERE j.customer_id = ?
            """;

        jdbcTemplate.update(deleteInvoiceSql, id);


        // 3. Delete job materials
        String deleteJobMaterialSql = """
            DELETE jm
            FROM job_material jm
            INNER JOIN job_order j ON jm.job_id = j.job_id
            WHERE j.customer_id = ?
            """;

        jdbcTemplate.update(deleteJobMaterialSql, id);


        // 4. Delete job orders
        String deleteJobOrderSql =
                "DELETE FROM job_order WHERE customer_id = ?";

        jdbcTemplate.update(deleteJobOrderSql, id);


        // 5. Finally delete customer
        String deleteCustomerSql =
                "DELETE FROM customer WHERE customer_id = ?";

        return jdbcTemplate.update(deleteCustomerSql, id);
    }
    // =====================================================
    // GET CUSTOMER BY USER ID
    // =====================================================
    public Customer getCustomerByUserId(int userId) {

        String sql =
                "SELECT * FROM customer WHERE user_id=?";

        return jdbcTemplate.queryForObject(
                sql,
                new BeanPropertyRowMapper<>(Customer.class),
                userId
        );
    }

    // =====================================================
    // COUNT CUSTOMER
    // =====================================================
    public int countCustomer() {

        String sql =
                "SELECT COUNT(*) FROM customer";

        return jdbcTemplate.queryForObject(
                sql,
                Integer.class
        );
    }

    // =====================================================
    // COUNT ORDERS
    // =====================================================
    public int countOrdersByCustomer(int customerId) {

        String sql =
                "SELECT COUNT(*) FROM job_order WHERE customer_id=?";

        return jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                customerId
        );
    }

    // =====================================================
    // ACTIVE JOBS
    // =====================================================
    public int countActiveJobs(int customerId) {

        String sql = """
                SELECT COUNT(*)
                FROM job_order
                WHERE customer_id = ?
                AND LOWER(status) IN ('pending', 'in progress')
                """;

        return jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                customerId
        );
    }

    // =====================================================
    // COMPLETED JOBS
    // =====================================================
    public int countCompletedJobs(int customerId) {

        String sql = """
                SELECT COUNT(*)
                FROM job_order
                WHERE customer_id = ?
                AND LOWER(status) = 'completed'
                """;

        return jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                customerId
        );
    }

    // =====================================================
    // PAYMENT SUMMARY
    // =====================================================
    public Map<String, Object> getPaymentSummary(int customerId) {

        String sql = """
                SELECT
                    COALESCE(SUM(i.amount), 0) AS total_invoice,
                    COALESCE(SUM(p.amount), 0) AS amount_paid,
                    COALESCE(SUM(i.amount), 0)
                    - COALESCE(SUM(p.amount), 0) AS amount_due
                FROM job_order j
                INNER JOIN invoice i
                    ON j.job_id = i.job_id
                LEFT JOIN payment p
                    ON i.invoice_id = p.invoice_id
                WHERE j.customer_id = ?
                """;

        return jdbcTemplate.queryForMap(sql, customerId);
    }
}