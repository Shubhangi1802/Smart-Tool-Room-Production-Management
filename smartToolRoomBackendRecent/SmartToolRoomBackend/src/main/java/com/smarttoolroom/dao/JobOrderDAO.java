
package com.smarttoolroom.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.smarttoolroom.model.JobOrder;

@Repository
public class JobOrderDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // ==========================================
    // ADD JOB ORDER
    // ==========================================
    public int addJobOrder(JobOrder jobOrder) {

        String sql = "INSERT INTO job_order "
                + "(customer_id, job_name, quantity, status) "
                + "VALUES (?, ?, ?, ?)";

        return jdbcTemplate.update(
                sql,
                jobOrder.getCustomer_id(),
                jobOrder.getJob_name(),
                jobOrder.getQuantity(),
                jobOrder.getStatus()
        );
    }

    // ==========================================
    // VIEW ALL JOB ORDERS
    // ==========================================
    public List<JobOrder> viewJobOrder() {

        String sql = "SELECT * FROM job_order";

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(JobOrder.class)
        );
    }

    // ==========================================
    // VIEW JOB ORDERS BY CUSTOMER ID
    // ==========================================
    public List<JobOrder> viewJobOrderByCustomer(int customerId) {

        String sql = "SELECT * FROM job_order WHERE customer_id = ?";

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(JobOrder.class),
                customerId
        );
    }

    // ==========================================
    // UPDATE JOB STATUS
    // ==========================================
    public int updateJobStatus(int jobId, String status) {

        String sql = "UPDATE job_order SET status = ? WHERE job_id = ?";

        return jdbcTemplate.update(sql, status, jobId);
    }

    // ==========================================
    // VIEW JOB ORDERS BY WORKER ID
    // ==========================================
    public List<JobOrder> viewJobOrderByWorker(int workerId) {

        String sql =
            "SELECT job_id, customer_id, machine_id, worker_id, " +
            "job_name, quantity, design_file, order_date, " +
            "start_date, complete_date, status " +
            "FROM job_order WHERE worker_id = ?";

        return jdbcTemplate.query(
            sql,
            new BeanPropertyRowMapper<>(JobOrder.class),
            workerId
        );
    }
}
