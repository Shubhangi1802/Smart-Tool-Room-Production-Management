package com.smarttoolroom.controller;

import java.util.LinkedHashMap;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.ChangePasswordRequest;
import com.smarttoolroom.model.LoginRequest;
import com.smarttoolroom.model.User;
import com.smarttoolroom.service.UserService;

@RestController
@RequestMapping("/user")
@CrossOrigin(
    origins = "http://localhost:8080",
    allowCredentials = "true"
)
public class UserController {

    @Autowired
    private UserService userService;

    // ================= LOGIN =================

    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(
            @RequestBody(required = false) LoginRequest request,
            HttpServletRequest httpRequest) {

        if (request == null
                || request.getUsername() == null
                || request.getPassword() == null
                || request.getUsername().isBlank()
                || request.getPassword().isBlank()) {

            return error(
                    HttpStatus.BAD_REQUEST,
                    "Username and password are required."
            );
        }

        User user = userService.login(
                request.getUsername(),
                request.getPassword()
        );

        if (user == null) {
            return error(
                    HttpStatus.UNAUTHORIZED,
                    "Invalid username or password, or account is inactive."
            );
        }

        String role = user.getRole() == null
                ? ""
                : user.getRole().trim().toUpperCase();

        if (!role.equals("ADMIN")
                && !role.equals("CUSTOMER")
                && !role.equals("WORKER")) {

            return error(
                    HttpStatus.FORBIDDEN,
                    "This account has an invalid role."
            );
        }

        // Invalidate an old session after successful authentication
        HttpSession oldSession = httpRequest.getSession(false);

        if (oldSession != null) {
            oldSession.invalidate();
        }

        // Create a new authenticated session
        HttpSession session = httpRequest.getSession(true);

        session.setAttribute("user_id", user.getUserId());
        session.setAttribute("userId", user.getUserId());
        session.setAttribute("username", user.getUsername());
        session.setAttribute("role", role);

        // Return safe user data; never send the password
        Map<String, Object> safeUser = new LinkedHashMap<>();
        safeUser.put("userId", user.getUserId());
        safeUser.put("user_id", user.getUserId());
        safeUser.put("username", user.getUsername());
        safeUser.put("role", role);
        safeUser.put("status", user.getStatus());

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", true);
        result.put("message", "Login successful.");
        result.put("user", safeUser);

        return ResponseEntity.ok(result);
    }

    // ================= SESSION CHECK =================

    @PostMapping("/me")
    public ResponseEntity<Map<String, Object>> currentUser(
            HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("user_id") == null
                || session.getAttribute("role") == null) {

            return error(
                    HttpStatus.UNAUTHORIZED,
                    "Login session not found. Please login again."
            );
        }

        Map<String, Object> user = new LinkedHashMap<>();
        user.put("success", true);
        user.put("userId", session.getAttribute("userId"));
        user.put("user_id", session.getAttribute("user_id"));
        user.put("username", session.getAttribute("username"));
        user.put("role", session.getAttribute("role"));

        return ResponseEntity.ok(user);
    }

    // ================= CHANGE PASSWORD =================

    @PostMapping("/change-password")
    public ResponseEntity<Map<String, Object>> changePassword(
            @RequestBody(required = false) ChangePasswordRequest request) {

        if (request == null
                || request.getUsername() == null
                || request.getOldPassword() == null
                || request.getNewPassword() == null) {

            return error(
                    HttpStatus.BAD_REQUEST,
                    "All password fields are required."
            );
        }

        if (request.getNewPassword().length() < 8) {
            return error(
                    HttpStatus.BAD_REQUEST,
                    "New password must contain at least 8 characters."
            );
        }

        boolean updated = userService.changePassword(
                request.getUsername(),
                request.getOldPassword(),
                request.getNewPassword()
        );

        if (!updated) {
            return error(
                    HttpStatus.BAD_REQUEST,
                    "Password change failed. Check your username and old password."
            );
        }

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", true);
        result.put("message", "Password changed successfully.");

        return ResponseEntity.ok(result);
    }

    // ================= LOGOUT =================

    @PostMapping("/logout")
    public ResponseEntity<Map<String, Object>> logout(
            HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate();
        }

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", true);
        result.put("message", "Logged out successfully.");

        return ResponseEntity.ok(result);
    }

    // ================= COMMON ERROR RESPONSE =================

    private ResponseEntity<Map<String, Object>> error(
            HttpStatus status,
            String message) {

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", false);
        result.put("message", message);

        return ResponseEntity.status(status).body(result);
    }
}