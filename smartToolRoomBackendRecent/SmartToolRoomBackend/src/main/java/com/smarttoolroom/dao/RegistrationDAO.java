package com.smarttoolroom.dao;

import java.sql.PreparedStatement;
import java.sql.Statement;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

@Repository
public class RegistrationDAO {

    private final JdbcTemplate jdbcTemplate;

    public RegistrationDAO(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Check whether username already exists
    public boolean usernameExists(String username) {

        String sql =
                "SELECT COUNT(*) FROM users WHERE username = ?";

        Integer count = jdbcTemplate.queryForObject(
                sql, Integer.class, username);

        return count != null && count > 0;
    }

    // Insert the login account into users table
    public long insertUser(
            String username,
            String encodedPassword,
            String role) {

        String sql =
                "INSERT INTO users (username, password, role, status) "
                + "VALUES (?, ?, ?, 'ACTIVE')";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {

            PreparedStatement ps = connection.prepareStatement(
                    sql, Statement.RETURN_GENERATED_KEYS);

            ps.setString(1, username);
            ps.setString(2, encodedPassword);
            ps.setString(3, role);

            return ps;

        }, keyHolder);

        Number generatedId = keyHolder.getKey();

        if (generatedId == null) {
            throw new IllegalStateException(
                    "Unable to generate user ID.");
        }

        return generatedId.longValue();
    }

    // Insert profile for CUSTOMER
    public void insertCustomerProfile(
            long userId,
            String name,
            String mobile,
            String email) {

        String sql =
                "INSERT INTO customer (user_id, name, mobile, email) "
                + "VALUES (?, ?, ?, ?)";

        jdbcTemplate.update(
                sql,
                userId,
                name,
                mobile,
                email);
    }

    // Insert profile for WORKER
    public void insertWorkerProfile(
            long userId,
            String name,
            String mobile,
            String email) {

        String sql =
                "INSERT INTO worker "
                + "(user_id, name, mobile, email, skill) "
                + "VALUES (?, ?, ?, ?, ?)";

        jdbcTemplate.update(
                sql,
                userId,
                name,
                mobile,
                email,
                "Not Assigned");
    }
}