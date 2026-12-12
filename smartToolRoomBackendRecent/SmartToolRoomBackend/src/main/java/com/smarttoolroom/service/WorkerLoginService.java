
package com.smarttoolroom.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.smarttoolroom.dao.WorkerLoginDAO;

@Service
public class WorkerLoginService {

    private final WorkerLoginDAO workerLoginDAO;

    public WorkerLoginService(WorkerLoginDAO workerLoginDAO) {
        this.workerLoginDAO = workerLoginDAO;
    }

    @Transactional(readOnly = true)
    public Map<String, Object> loginWorker(
            String username,
            String password) {

        if (username == null || username.isBlank()
                || password == null || password.isBlank()) {

            throw new IllegalArgumentException(
                "Username and password are required.");
        }

        Optional<Map<String, Object>> result =
            workerLoginDAO.findWorkerByUsername(username.trim());

        if (result.isEmpty()) {
            throw new IllegalArgumentException(
                "Invalid username or password.");
        }

        Map<String, Object> user = result.get();

        String storedPassword = (String) user.get("password");

        if (storedPassword == null ||
                !MessageDigest.isEqual(
                    storedPassword.getBytes(StandardCharsets.UTF_8),
                    password.getBytes(StandardCharsets.UTF_8))) {

            throw new IllegalArgumentException(
                "Invalid username or password.");
        }

        String role = String.valueOf(user.get("role"));
        String status = String.valueOf(user.get("status"));

        if (!"WORKER".equalsIgnoreCase(role)) {
            throw new IllegalArgumentException(
                "This login is only for workers.");
        }

        if (!"ACTIVE".equalsIgnoreCase(status)) {
            throw new IllegalArgumentException(
                "Your account is inactive.");
        }

        Object workerId = user.get("worker_id");
        Object userId = user.get("user_id");

        if (workerId == null || userId == null) {
            throw new IllegalArgumentException(
                "Worker profile is not linked to this account.");
        }

        Map<String, Object> workerDetails = new HashMap<>();

        workerDetails.put("user_id", userId);
        workerDetails.put("worker_id", workerId);
        workerDetails.put("username", user.get("username"));
        workerDetails.put("worker_name", user.get("worker_name"));

        // Worker profile details
        workerDetails.put("mobile", user.get("worker_mobile"));
        workerDetails.put("email", user.get("worker_email"));
        workerDetails.put("skill", user.get("worker_skill"));

        workerDetails.put("role", "WORKER");

        return workerDetails;
    }
}
