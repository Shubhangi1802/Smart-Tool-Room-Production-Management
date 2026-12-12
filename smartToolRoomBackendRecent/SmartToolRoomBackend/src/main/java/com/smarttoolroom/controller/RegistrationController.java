package com.smarttoolroom.controller;

import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.RegistrationRequest;
import com.smarttoolroom.service.RegistrationService;

@RestController
@RequestMapping("/user")
@CrossOrigin(
    origins = "http://localhost:8080",
    allowCredentials = "true"
)
public class RegistrationController {

    private final RegistrationService registrationService;

    public RegistrationController(
            RegistrationService registrationService) {
        this.registrationService = registrationService;
    }

    @PostMapping("/register")
    public ResponseEntity<Map<String, Object>> register(
            @RequestBody(required = false) RegistrationRequest request) {

        try {
            Map<String, Object> result =
                    registrationService.register(request);

            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(result);

        } catch (IllegalArgumentException ex) {
            return error(HttpStatus.BAD_REQUEST, ex.getMessage());

        } catch (DataIntegrityViolationException ex) {
            return error(
                    HttpStatus.CONFLICT,
                    "This username or profile is already registered. "
                    + "Please check your details.");

        } catch (Exception ex) {
            ex.printStackTrace();

            return error(
                    HttpStatus.INTERNAL_SERVER_ERROR,
                    "Registration failed. Please check the server logs.");
        }
    }

    private ResponseEntity<Map<String, Object>> error(
            HttpStatus status,
            String message) {

        Map<String, Object> body = new LinkedHashMap<>();
        body.put("success", false);
        body.put("message", message);

        return ResponseEntity.status(status).body(body);
    }
}