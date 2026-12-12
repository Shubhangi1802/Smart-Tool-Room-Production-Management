package com.smarttoolroom.service;

import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.smarttoolroom.dao.RegistrationDAO;
import com.smarttoolroom.model.RegistrationRequest;
import com.smarttoolroom.util.PasswordUtil;

@Service
public class RegistrationService {

    private final RegistrationDAO registrationDAO;

    private static final Pattern MOBILE_PATTERN =
            Pattern.compile("^[0-9]{10}$");

    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");

    public RegistrationService(RegistrationDAO registrationDAO) {
        this.registrationDAO = registrationDAO;
    }

    @Transactional
    public Map<String, Object> register(
            RegistrationRequest request) {

        if (request == null) {
            throw new IllegalArgumentException(
                    "Registration details are required.");
        }

        String name = clean(request.getName());
        String username = clean(request.getUsername());
        String password = request.getPassword();
        String mobile = clean(request.getMobile());
        String email = clean(request.getEmail());
        String role = clean(request.getRole())
                .toUpperCase(Locale.ROOT);

        if (name.isEmpty()
                || username.isEmpty()
                || password == null
                || password.isBlank()
                || mobile.isEmpty()
                || email.isEmpty()
                || role.isEmpty()) {

            throw new IllegalArgumentException(
                    "Please complete all required fields.");
        }

        if (name.length() > 100 || username.length() > 50) {
            throw new IllegalArgumentException(
                    "Name or username is too long.");
        }

        if (username.length() < 3) {
            throw new IllegalArgumentException(
                    "Username must contain at least 3 characters.");
        }

        if (password.length() < 8) {
            throw new IllegalArgumentException(
                    "Password must contain at least 8 characters.");
        }

        if (!MOBILE_PATTERN.matcher(mobile).matches()) {
            throw new IllegalArgumentException(
                    "Enter a valid 10-digit mobile number.");
        }

        if (email.length() > 150
                || !EMAIL_PATTERN.matcher(email).matches()) {
            throw new IllegalArgumentException(
                    "Enter a valid email address.");
        }

        // Never allow a public registration to create an administrator.
        if ("ADMIN".equals(role)) {
            throw new IllegalArgumentException(
                    "Admin accounts must be created by an authorized administrator.");
        }

        if (!"CUSTOMER".equals(role) && !"WORKER".equals(role)) {
            throw new IllegalArgumentException(
                    "Please select a valid role.");
        }

        if (registrationDAO.usernameExists(username)) {
            throw new IllegalArgumentException(
                    "This username is already registered.");
        }

        String encodedPassword = PasswordUtil.encode(password);

        long userId = registrationDAO.insertUser(
                username,
                encodedPassword,
                role);

        if ("CUSTOMER".equals(role)) {
            registrationDAO.insertCustomerProfile(
                    userId, name, mobile, email);
        } else {
            registrationDAO.insertWorkerProfile(
                    userId, name, mobile, email);
        }

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", true);
        result.put("message",
                "Registration successful. Please login.");
        result.put("user_id", userId);
        result.put("username", username);
        result.put("role", role);

        return result;
    }

    private String clean(String value) {
        return value == null ? "" : value.trim();
    }
}