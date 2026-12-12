package com.smarttoolroom.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.smarttoolroom.model.Invoice;

@Repository
public class InvoiceDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    // =====================================================
    // GENERATE INVOICE
    // =====================================================

    public int generateInvoice(Invoice invoice) {

        String sql =
                "INSERT INTO invoice(job_id, amount) VALUES(?, ?)";

        return jdbcTemplate.update(
                sql,
                invoice.getJobId(),
                invoice.getAmount()
        );
    }


    // =====================================================
    // GET INVOICE BY ID
    // =====================================================

    public Invoice getInvoiceById(int invoiceId) {

        String sql =
                "SELECT invoice_id, job_id, amount " +
                "FROM invoice " +
                "WHERE invoice_id = ?";

        return jdbcTemplate.queryForObject(
                sql,
                (rs, rowNum) -> {

                    Invoice invoice = new Invoice();

                    invoice.setInvoiceId(
                            rs.getInt("invoice_id")
                    );

                    invoice.setJobId(
                            rs.getInt("job_id")
                    );

                    invoice.setAmount(
                            rs.getDouble("amount")
                    );

                    return invoice;
                },
                invoiceId
        );
    }


    // =====================================================
    // GET ALL INVOICES
    // =====================================================

    public List<Invoice> getAllInvoices() {

        String sql =
                "SELECT invoice_id, job_id, amount " +
                "FROM invoice " +
                "ORDER BY invoice_id DESC";

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> {

                    Invoice invoice = new Invoice();

                    invoice.setInvoiceId(
                            rs.getInt("invoice_id")
                    );

                    invoice.setJobId(
                            rs.getInt("job_id")
                    );

                    invoice.setAmount(
                            rs.getDouble("amount")
                    );

                    return invoice;
                }
        );
    }


    // =====================================================
    // GET CUSTOMER INVOICES
    // =====================================================

    public List<Invoice> getCustomerInvoices(int customerId) {

        String sql =
                "SELECT i.invoice_id, i.job_id, i.amount " +
                "FROM invoice i " +
                "INNER JOIN job_order j " +
                "ON i.job_id = j.job_id " +
                "WHERE j.customer_id = ? " +
                "ORDER BY i.invoice_id DESC";

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> {

                    Invoice invoice = new Invoice();

                    invoice.setInvoiceId(
                            rs.getInt("invoice_id")
                    );

                    invoice.setJobId(
                            rs.getInt("job_id")
                    );

                    invoice.setAmount(
                            rs.getDouble("amount")
                    );

                    return invoice;
                },
                customerId
        );
    }
}