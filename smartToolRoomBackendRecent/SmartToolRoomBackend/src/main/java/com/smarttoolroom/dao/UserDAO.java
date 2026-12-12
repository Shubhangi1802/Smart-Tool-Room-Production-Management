package com.smarttoolroom.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.stereotype.Repository;

import com.smarttoolroom.model.User;
import com.smarttoolroom.util.PasswordUtil;

@Repository
public class UserDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Find user by username
    public User findByUsername(String username) {

        String sql =
                "SELECT user_id, username, password, role, status "
                + "FROM users WHERE username = ? LIMIT 1";

        try {
            return jdbcTemplate.queryForObject(
                    sql,
                    new BeanPropertyRowMapper<>(User.class),
                    username
            );

        } catch (EmptyResultDataAccessException ex) {
            return null;
        }
    }

    // Change password safely
    public boolean changePassword(
            String username,
            String oldPassword,
            String newPassword) {

        User user = findByUsername(username);

        if (user == null
                || !PasswordUtil.matches(
                        oldPassword, user.getPassword())) {
            return false;
        }

        String encodedPassword = PasswordUtil.encode(newPassword);

        String sql =
                "UPDATE users SET password = ? WHERE username = ?";

        return jdbcTemplate.update(
                sql, encodedPassword, username) > 0;
    }
}