package com.smarttoolroom.service;

import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.smarttoolroom.dao.RegistrationDAO;
import com.smarttoolroom.model.AdminCreateRequest;
import com.smarttoolroom.util.PasswordUtil;

@Service
public class AdminAccountService {

    private final RegistrationDAO registrationDAO;

    public AdminAccountService(RegistrationDAO registrationDAO) {
        this.registrationDAO = registrationDAO;
    }

    @Transactional
    public Map<String, Object> createAdmin(
            AdminCreateRequest request) {

        if (request == null
                || request.getUsername() == null
                || request.getPassword() == null) {
            throw new IllegalArgumentException(
                    "Username and password are required.");
        }

        String username = request.getUsername().trim();
        String password = request.getPassword();

        if (username.length() < 3 || username.length() > 100) {
            throw new IllegalArgumentException(
                    "Username must contain 3 to 100 characters.");
        }

        if (password.length() < 8) {
            throw new IllegalArgumentException(
                    "Password must contain at least 8 characters.");
        }

        if (registrationDAO.usernameExists(username)) {
            throw new IllegalArgumentException(
                    "This username is already registered.");
        }

        String encodedPassword = PasswordUtil.encode(password);

        long userId = registrationDAO.insertUser(
                username,
                encodedPassword,
                "ADMIN");

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", true);
        result.put("message", "New Admin account created successfully.");
        result.put("user_id", userId);
        result.put("username", username);
        result.put("role", "ADMIN");

        return result;
    }
}