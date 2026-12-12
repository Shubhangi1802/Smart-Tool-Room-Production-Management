
package com.smarttoolroom.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.smarttoolroom.model.Worker;
import com.smarttoolroom.service.WorkerService;
import com.smarttoolroom.service.JobOrderService;

@RestController
@CrossOrigin(
    origins = "http://localhost:8080",
    allowCredentials = "true"
)
public class WorkerController {

    @Autowired
    private WorkerService workerService;

    @Autowired
    private JobOrderService jobOrderService;

    // =====================================================
    // GET LOGGED-IN WORKER ID FROM SESSION
    // =====================================================

    private Integer getLoggedInWorkerId(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null
                || !"WORKER".equals(session.getAttribute("role"))
                || session.getAttribute("worker_id") == null) {
            return null;
        }

        Object id = session.getAttribute("worker_id");

        if (id instanceof Number) {
            return ((Number) id).intValue();
        }

        try {
            return Integer.parseInt(id.toString());
        } catch (NumberFormatException ex) {
            return null;
        }
    }

    // =====================================================
    // MY ASSIGNED JOBS - LOGGED-IN WORKER ONLY
    // GET /worker/my-jobs
    // =====================================================

    @GetMapping("/worker/my-jobs")
    public ResponseEntity<?> getMyJobs(HttpServletRequest request) {

        Integer workerId = getLoggedInWorkerId(request);

        if (workerId == null) {
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", "Please log in as a worker.");

            return ResponseEntity
                    .status(HttpStatus.UNAUTHORIZED)
                    .body(response);
        }

        return ResponseEntity.ok(
                jobOrderService.viewJobOrderByWorker(workerId)
        );
    }

    // =====================================================
    // ADD WORKER
    // =====================================================

    @PostMapping("/worker/add")
    public ResponseEntity<String> addWorker(
            @RequestBody Worker worker) {

        if (worker.getName() == null
                || !worker.getName().matches("^[A-Za-z ]+$")) {
            return ResponseEntity.badRequest()
                    .body("Invalid Worker Name");
        }

        if (worker.getMobile() == null
                || !worker.getMobile().matches("\\d{10}")) {
            return ResponseEntity.badRequest()
                    .body("Mobile Number must be exactly 10 digits");
        }

        if (worker.getEmail() == null
                || !worker.getEmail().matches(
                    "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            return ResponseEntity.badRequest()
                    .body("Invalid Email Address");
        }

        if (worker.getSkill() == null
                || worker.getSkill().trim().isEmpty()) {
            return ResponseEntity.badRequest()
                    .body("Worker Skill is required");
        }

        if (worker.getUsername() == null
                || worker.getUsername().trim().isEmpty()) {
            return ResponseEntity.badRequest()
                    .body("Username is required");
        }

        if (worker.getPassword() == null
                || worker.getPassword().trim().isEmpty()) {
            return ResponseEntity.badRequest()
                    .body("Password is required");
        }

        try {
            int result = workerService.addWorker(
                    worker,
                    worker.getUsername(),
                    worker.getPassword()
            );

            if (result > 0) {
                return ResponseEntity.ok("Worker Added Successfully");
            }

            return ResponseEntity.internalServerError()
                    .body("Worker Not Added");

        } catch (Exception e) {
            e.printStackTrace();

            return ResponseEntity.internalServerError()
                    .body("Error while adding worker: " + e.getMessage());
        }
    }

    // =====================================================
    // VIEW ALL WORKERS
    // =====================================================

    @GetMapping("/worker/view")
    public List<Worker> viewWorker() {
        return workerService.viewWorker();
    }

    // =====================================================
    // GET WORKER BY ID
    // =====================================================

    @GetMapping("/worker/{workerId}")
    public ResponseEntity<?> getWorkerById(
            @PathVariable int workerId) {

        Worker worker = workerService.getWorkerById(workerId);

        if (worker == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(worker);
    }

    // =====================================================
    // EDIT WORKER
    // =====================================================

    @PutMapping("/worker/edit")
    public ResponseEntity<String> editWorker(
            @RequestBody Worker worker) {

        int result = workerService.editWorker(worker);

        if (result > 0) {
            return ResponseEntity.ok("Worker Updated Successfully");
        }

        return ResponseEntity.badRequest()
                .body("Worker Not Updated");
    }

    // =====================================================
    // DELETE WORKER
    // =====================================================

    @DeleteMapping("/worker/delete/{id}")
    public ResponseEntity<String> deleteWorker(
            @PathVariable int id) {

        try {
            int result = workerService.deleteWorker(id);

            if (result > 0) {
                return ResponseEntity.ok("Worker Deleted Successfully");
            }

            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body("Worker Not Found");

        } catch (Exception e) {
            e.printStackTrace();

            return ResponseEntity.status(HttpStatus.CONFLICT)
                    .body("Cannot delete worker: " + e.getMessage());
        }
    }

    // =====================================================
    // ASSIGN SKILL
    // =====================================================

    @PutMapping("/worker/assignSkill/{id}")
    public ResponseEntity<String> assignSkill(
            @PathVariable int id,
            @RequestBody Worker worker) {

        if (worker.getSkill() == null
                || worker.getSkill().trim().isEmpty()) {
            return ResponseEntity.badRequest()
                    .body("Worker Skill is required");
        }

        int result = workerService.assignSkill(id, worker.getSkill());

        if (result > 0) {
            return ResponseEntity.ok("Skill Assigned Successfully");
        }

        return ResponseEntity.badRequest()
                .body("Skill Not Assigned");
    }

    // =====================================================
    // SEARCH WORKER
    // =====================================================

    @GetMapping("/worker/search/{id}")
    public Worker searchWorker(@PathVariable int id) {
        return workerService.searchWorker(id);
    }

    // =====================================================
    // COUNT WORKERS
    // =====================================================

    @GetMapping("/worker/count")
    public int countWorker() {
        return workerService.countWorker();
    }
}
