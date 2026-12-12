
package com.smarttoolroom.controller;

import java.util.List;
import java.util.Locale;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.JobOrder;
import com.smarttoolroom.service.JobOrderService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@RestController
@RequestMapping("/joborder")
@CrossOrigin(origins = "http://localhost:8080")
public class JobOrderController {

    @Autowired
    private JobOrderService jobOrderService;

    // ADD JOB ORDER
    @PostMapping("/add")
    public ResponseEntity<String> addJobOrder(
            @RequestBody JobOrder jobOrder) {

        try {
            if (jobOrder.getCustomer_id() <= 0) {
                return ResponseEntity.badRequest()
                        .body("Valid customer_id is required.");
            }

            if (jobOrder.getJob_name() == null
                    || jobOrder.getJob_name().trim().isEmpty()) {
                return ResponseEntity.badRequest()
                        .body("Job name is required.");
            }

            if (jobOrder.getQuantity() <= 0) {
                return ResponseEntity.badRequest()
                        .body("Quantity must be greater than zero.");
            }

            if (jobOrder.getStatus() == null
                    || jobOrder.getStatus().trim().isEmpty()) {
                jobOrder.setStatus("PENDING");
            } else {
                jobOrder.setStatus(
                        jobOrder.getStatus().trim()
                                .toUpperCase(Locale.ROOT));
            }

            int result = jobOrderService.addJobOrder(jobOrder);

            if (result > 0) {
                return ResponseEntity.status(HttpStatus.CREATED)
                        .body("Job Order Added Successfully");
            }

            return ResponseEntity.status(
                    HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Job Order was not inserted.");

        } catch (Exception e) {
            e.printStackTrace();

            return ResponseEntity.status(
                    HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Failed to save order: " + e.getMessage());
        }
    }

    // VIEW ALL JOB ORDERS
    @GetMapping("/view")
    public ResponseEntity<List<JobOrder>> viewJobOrder() {
        return ResponseEntity.ok(jobOrderService.viewJobOrder());
    }

    // VIEW JOB ORDERS BY CUSTOMER ID
    @GetMapping("/customer/{customerId}")
    public ResponseEntity<List<JobOrder>> viewJobOrderByCustomer(
            @PathVariable int customerId) {

        if (customerId <= 0) {
            return ResponseEntity.badRequest().build();
        }

        return ResponseEntity.ok(
                jobOrderService.viewJobOrderByCustomer(customerId));
    }

    // UPDATE JOB STATUS
    @PutMapping("/status/{jobId}")
    public ResponseEntity<String> updateJobStatus(
            @PathVariable int jobId,
            @RequestParam String status) {

        if (jobId <= 0) {
            return ResponseEntity.badRequest()
                    .body("Invalid job ID");
        }

        if (status == null || status.trim().isEmpty()) {
            return ResponseEntity.badRequest()
                    .body("Job status is required");
        }

        String normalizedStatus =
                status.trim().toUpperCase(Locale.ROOT);

        if (!normalizedStatus.matches(
                "PENDING|ASSIGNED|IN_PROGRESS|COMPLETED")) {
            return ResponseEntity.badRequest()
                    .body("Invalid Job Status");
        }

        try {
            int result = jobOrderService.updateJobStatus(
                    jobId, normalizedStatus);

            if (result > 0) {
                return ResponseEntity.ok(
                        "Job Status Updated Successfully");
            }

            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body("Job Not Found");

        } catch (Exception e) {
            e.printStackTrace();

            return ResponseEntity.status(
                    HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Failed to update job status");
        }
    }

    // VIEW JOB ORDERS BY WORKER ID

@GetMapping("/worker/{workerId}")
public ResponseEntity<List<JobOrder>> viewJobOrdersByWorker(
        @PathVariable int workerId,
        HttpServletRequest request) {

    HttpSession session = request.getSession(false);

    // Worker must be logged in
    if (session == null
            || !"WORKER".equals(session.getAttribute("role"))
            || session.getAttribute("worker_id") == null) {
        return ResponseEntity.status(401).build();
    }

    Object sessionWorkerId = session.getAttribute("worker_id");
    int loggedInWorkerId;

    try {
        loggedInWorkerId = Integer.parseInt(
                String.valueOf(sessionWorkerId));
    } catch (NumberFormatException ex) {
        return ResponseEntity.status(401).build();
    }

    // Reject requests for another worker's jobs
    if (workerId != loggedInWorkerId) {
        return ResponseEntity.status(403).build();
    }

    List<JobOrder> orders =
            jobOrderService.viewJobOrderByWorker(loggedInWorkerId);

    return ResponseEntity.ok(orders);
}

    // START JOB
    @PutMapping("/start/{jobId}")
    public ResponseEntity<String> startJob(
            @PathVariable int jobId) {

        if (jobId <= 0) {
            return ResponseEntity.badRequest()
                    .body("Invalid job ID");
        }

        try {
            int result = jobOrderService.updateJobStatus(
                    jobId, "IN_PROGRESS");

            if (result > 0) {
                return ResponseEntity.ok("Job started successfully");
            }

            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body("Job Not Found");

        } catch (Exception e) {
            e.printStackTrace();

            return ResponseEntity.status(
                    HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Failed to start job");
        }
    }

    // COMPLETE JOB
    @PutMapping("/complete/{jobId}")
    public ResponseEntity<String> completeJob(
            @PathVariable int jobId) {

        if (jobId <= 0) {
            return ResponseEntity.badRequest()
                    .body("Invalid job ID");
        }

        try {
            int result = jobOrderService.updateJobStatus(
                    jobId, "COMPLETED");

            if (result > 0) {
                return ResponseEntity.ok(
                        "Job completed successfully");
            }

            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body("Job Not Found");

        } catch (Exception e) {
            e.printStackTrace();

            return ResponseEntity.status(
                    HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Failed to complete job");
        }
    }
}
