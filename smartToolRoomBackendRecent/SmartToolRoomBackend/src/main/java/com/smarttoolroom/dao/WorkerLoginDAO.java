
package com.smarttoolroom.dao;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class WorkerLoginDAO {

    private final JdbcTemplate jdbcTemplate;

    public WorkerLoginDAO(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Optional<Map<String, Object>> findWorkerByUsername(
            String username) {

        String sql =
            "SELECT " +
            "u.user_id, " +
            "u.username, " +
            "u.password, " +
            "u.role, " +
            "u.status, " +
            "w.worker_id, " +
            "w.name AS worker_name, " +
            "w.mobile AS worker_mobile, " +
            "w.email AS worker_email, " +
            "w.skill AS worker_skill " +
            "FROM users u " +
            "LEFT JOIN worker w ON u.user_id = w.user_id " +
            "WHERE u.username = ? LIMIT 1";

        return jdbcTemplate.query(sql, rs -> {

            if (!rs.next()) {
                return Optional.empty();
            }

            Map<String, Object> worker = new HashMap<>();

            worker.put("user_id", rs.getObject("user_id"));
            worker.put("username", rs.getString("username"));
            worker.put("password", rs.getString("password"));
            worker.put("role", rs.getString("role"));
            worker.put("status", rs.getString("status"));

            worker.put("worker_id", rs.getObject("worker_id"));
            worker.put("worker_name", rs.getString("worker_name"));
            worker.put("worker_mobile", rs.getString("worker_mobile"));
            worker.put("worker_email", rs.getString("worker_email"));
            worker.put("worker_skill", rs.getString("worker_skill"));

            return Optional.of(worker);
        }, username);
    }
}
