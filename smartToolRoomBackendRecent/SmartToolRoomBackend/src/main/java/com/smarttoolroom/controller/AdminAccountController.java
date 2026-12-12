package com.smarttoolroom.controller;

import java.util.LinkedHashMap;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.AdminCreateRequest;
import com.smarttoolroom.service.AdminAccountService;

@RestController
@RequestMapping("/admin/users")
@CrossOrigin(
    origins = "http://localhost:8080",
    allowCredentials = "true"
)
public class AdminAccountController {

    private final AdminAccountService adminAccountService;

    public AdminAccountController(
            AdminAccountService adminAccountService) {
        this.adminAccountService = adminAccountService;
    }

    @PostMapping("/create-admin")
    public ResponseEntity<Map<String, Object>> createAdmin(
            @RequestBody(required = false) AdminCreateRequest request,
            HttpServletRequest httpRequest) {

        // Only an authenticated ADMIN session can create admins.
        HttpSession session = httpRequest.getSession(false);

        if (session == null
                || !"ADMIN".equalsIgnoreCase(
                        String.valueOf(session.getAttribute("role")))) {

            return error(
                    HttpStatus.FORBIDDEN,
                    "Only an authenticated administrator can create another admin.");
        }

        try {
            Map<String, Object> result =
                    adminAccountService.createAdmin(request);

            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(result);

        } catch (IllegalArgumentException ex) {
            return error(HttpStatus.BAD_REQUEST, ex.getMessage());

        } catch (DataIntegrityViolationException ex) {
            return error(
                    HttpStatus.CONFLICT,
                    "Username already exists or violates a database constraint.");

        } catch (Exception ex) {
            ex.printStackTrace();

            return error(
                    HttpStatus.INTERNAL_SERVER_ERROR,
                    "Admin account creation failed.");
        }
    }

    private ResponseEntity<Map<String, Object>> error(
            HttpStatus status, String message) {

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("success", false);
        result.put("message", message);

        return ResponseEntity.status(status).body(result);
    }
}