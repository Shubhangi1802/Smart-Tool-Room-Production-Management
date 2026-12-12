
package com.smarttoolroom.controller;

import java.util.LinkedHashMap;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.WorkerLoginRequest;
import com.smarttoolroom.service.WorkerLoginService;

@RestController
@RequestMapping("/worker/auth")
@CrossOrigin(
    origins = "http://localhost:8080",
    allowCredentials = "true"
)
public class WorkerLoginController {

    private final WorkerLoginService workerLoginService;

    public WorkerLoginController(
            WorkerLoginService workerLoginService) {
        this.workerLoginService = workerLoginService;
    }

    // ================= LOGIN =================

    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(
            @RequestBody WorkerLoginRequest request,
            HttpServletRequest httpRequest) {

        try {
            if (request == null
                    || request.getUsername() == null
                    || request.getPassword() == null
                    || request.getUsername().isBlank()
                    || request.getPassword().isBlank()) {

                return response(
                    HttpStatus.BAD_REQUEST,
                    false,
                    "Username and password are required."
                );
            }

            Map<String, Object> worker =
                workerLoginService.loginWorker(
                    request.getUsername(),
                    request.getPassword()
                );

            // Invalidate the old session, if any
            HttpSession oldSession =
                httpRequest.getSession(false);

            if (oldSession != null) {
                oldSession.invalidate();
            }

            // Create a new session
            HttpSession session =
                httpRequest.getSession(true);

            session.setAttribute("user_id",
                    worker.get("user_id"));

            session.setAttribute("worker_id",
                    worker.get("worker_id"));

            session.setAttribute("username",
                    worker.get("username"));

            session.setAttribute("worker_name",
                    worker.get("worker_name"));

            session.setAttribute("role", "WORKER");

            // Store profile details in session
            session.setAttribute("mobile",
                    worker.get("mobile"));

            session.setAttribute("email",
                    worker.get("email"));

            session.setAttribute("skill",
                    worker.get("skill"));

            // Do not return the password to frontend
            Map<String, Object> safeWorker =
                new LinkedHashMap<>();

            safeWorker.put("user_id", worker.get("user_id"));
            safeWorker.put("worker_id", worker.get("worker_id"));
            safeWorker.put("username", worker.get("username"));
            safeWorker.put("worker_name", worker.get("worker_name"));
            safeWorker.put("role", "WORKER");
            safeWorker.put("mobile", worker.get("mobile"));
            safeWorker.put("email", worker.get("email"));
            safeWorker.put("skill", worker.get("skill"));

            Map<String, Object> result =
                new LinkedHashMap<>();

            result.put("success", true);
            result.put("message", "Login successful.");
            result.put("worker", safeWorker);

            return ResponseEntity.ok(result);

        } catch (IllegalArgumentException ex) {

            return response(
                HttpStatus.UNAUTHORIZED,
                false,
                ex.getMessage()
            );

        } catch (Exception ex) {

            ex.printStackTrace();

            return response(
                HttpStatus.INTERNAL_SERVER_ERROR,
                false,
                "Login failed due to a server error."
            );
        }
    }

    // ================= CURRENT WORKER PROFILE =================

    @PostMapping("/me")
    public ResponseEntity<Map<String, Object>> currentWorker(
            HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null
                || !"WORKER".equals(session.getAttribute("role"))
                || session.getAttribute("worker_id") == null) {

            return response(
                HttpStatus.UNAUTHORIZED,
                false,
                "Worker session not found. Please login again."
            );
        }

        Map<String, Object> result =
            new LinkedHashMap<>();

        result.put("success", true);
        result.put("user_id", session.getAttribute("user_id"));
        result.put("worker_id", session.getAttribute("worker_id"));
        result.put("username", session.getAttribute("username"));
        result.put("worker_name", session.getAttribute("worker_name"));
        result.put("role", session.getAttribute("role"));

        result.put("mobile", session.getAttribute("mobile"));
        result.put("email", session.getAttribute("email"));
        result.put("skill", session.getAttribute("skill"));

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

        Map<String, Object> result =
            new LinkedHashMap<>();

        result.put("success", true);
        result.put("message", "Logged out successfully.");

        return ResponseEntity.ok(result);
    }

    // ================= COMMON RESPONSE =================

    private ResponseEntity<Map<String, Object>> response(
            HttpStatus status,
            boolean success,
            String message) {

        Map<String, Object> result =
            new LinkedHashMap<>();

        result.put("success", success);
        result.put("message", message);

        return ResponseEntity.status(status).body(result);
    }
}
