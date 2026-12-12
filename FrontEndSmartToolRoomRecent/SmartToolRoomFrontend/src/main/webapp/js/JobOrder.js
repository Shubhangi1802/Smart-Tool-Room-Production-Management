
"use strict";

// ==========================================================
// SMART TOOL ROOM - JOB ORDER JAVASCRIPT
// ==========================================================

const JOB_API_URL = "http://localhost:8082/joborder";
const WORKER_API_URL = "http://localhost:8082/worker/view";

console.log("JobOrder.js loaded successfully");
console.log("Job API:", JOB_API_URL);

// ==========================================================
// 1. LOAD WORKERS INTO DROPDOWN
// ==========================================================

function loadWorkers() {
    const workerElement = document.getElementById("worker_id");

    // Run only when the worker dropdown exists
    if (!workerElement) {
        return;
    }

    workerElement.innerHTML =
        '<option value="">Loading workers...</option>';

    fetch(WORKER_API_URL)
        .then(function (response) {
            if (!response.ok) {
                throw new Error("Worker API HTTP " + response.status);
            }
            return response.json();
        })
        .then(function (workers) {
            workerElement.innerHTML =
                '<option value="">Select Worker</option>';

            if (!Array.isArray(workers) || workers.length === 0) {
                workerElement.innerHTML =
                    '<option value="">No workers available</option>';
                showError("No workers found. Please add a worker first.");
                return;
            }

            workers.forEach(function (worker) {
                // Support camelCase and snake_case JSON properties
                const workerId =
                    worker.workerId != null
                        ? worker.workerId
                        : worker.worker_id;

                const workerName = worker.name || worker.workerName || "";
                const workerSkill = worker.skill || "";

                if (workerId == null) {
                    console.warn("Worker ID missing in record:", worker);
                    return;
                }

                const option = document.createElement("option");
                option.value = workerId;

                option.textContent =
                    workerName +
                    " (ID: " + workerId + ")" +
                    (workerSkill ? " - " + workerSkill : "");

                workerElement.appendChild(option);
            });

            if (workerElement.options.length <= 1) {
                workerElement.innerHTML =
                    '<option value="">Worker records have invalid IDs</option>';
                showError("Could not find valid worker IDs in the API response.");
            } else {
                console.log("Workers loaded:", workers.length);
            }
        })
        .catch(function (error) {
            console.error("Load Workers Error:", error);

            workerElement.innerHTML =
                '<option value="">Unable to load workers</option>';

            showError(
                "Unable to load workers. Check whether " +
                "http://localhost:8082/worker/view is working."
            );
        });
}

// ==========================================================
// 2. CREATE JOB ORDER
// ==========================================================

function validateJobOrder() {
    console.log("Create Job Order button clicked");

    const customerElement = document.getElementById("customer_id");
    const machineElement = document.getElementById("machine_id");
    const workerElement = document.getElementById("worker_id");
    const jobNameElement = document.getElementById("job_name");
    const quantityElement = document.getElementById("quantity");
    const orderDateElement = document.getElementById("order_date");
    const designElement = document.getElementById("design_file");
    const statusElement = document.getElementById("status");
    const buttonElement = document.getElementById("createJobBtn");

    if (
        !customerElement ||
        !machineElement ||
        !workerElement ||
        !jobNameElement ||
        !quantityElement ||
        !orderDateElement ||
        !designElement ||
        !statusElement ||
        !buttonElement
    ) {
        alert("Form fields not found. Please check AddJobOrder.jsp.");
        console.error("One or more form elements are missing.");
        return;
    }

    hideMessage();

    const customerId = customerElement.value.trim();
    const machineId = machineElement.value.trim();
    const workerId = workerElement.value.trim();
    const jobName = jobNameElement.value.trim();
    const quantity = quantityElement.value.trim();
    const orderDate = orderDateElement.value;
    const status = statusElement.value;

    // The current backend accepts a design filename, not file bytes.
    let designFile = "";

    if (designElement.files && designElement.files.length > 0) {
        designFile = designElement.files[0].name;
    }

    // ---------------- VALIDATION ----------------

    if (!customerId || !Number.isInteger(Number(customerId)) ||
        Number(customerId) <= 0) {
        showError("Please enter a valid Customer ID.");
        customerElement.focus();
        return;
    }

    if (!machineId || !Number.isInteger(Number(machineId)) ||
        Number(machineId) <= 0) {
        showError("Please enter a valid Machine ID.");
        machineElement.focus();
        return;
    }

    if (!workerId || !Number.isInteger(Number(workerId)) ||
        Number(workerId) <= 0) {
        showError("Please select a valid Worker.");
        workerElement.focus();
        return;
    }

    if (!jobName) {
        showError("Please enter Job Name.");
        jobNameElement.focus();
        return;
    }

    if (!quantity || !Number.isInteger(Number(quantity)) ||
        Number(quantity) <= 0) {
        showError("Quantity must be a positive whole number.");
        quantityElement.focus();
        return;
    }

    if (!orderDate) {
        showError("Please select Order Date.");
        orderDateElement.focus();
        return;
    }

    if (!status) {
        showError("Please select Job Status.");
        statusElement.focus();
        return;
    }

    // ---------------- REQUEST OBJECT ----------------

    const jobOrder = {
        customer_id: Number(customerId),
        machine_id: Number(machineId),
        worker_id: Number(workerId),
        job_name: jobName,
        quantity: Number(quantity),
        design_file: designFile,
        order_date: orderDate,
        status: status
    };

    console.log("Job Order Request:", jobOrder);

    // ---------------- DISABLE BUTTON ----------------

    buttonElement.disabled = true;
    buttonElement.innerHTML =
        '<i class="fa-solid fa-spinner fa-spin me-2"></i>Creating...';

    // ---------------- API REQUEST ----------------

    fetch(JOB_API_URL + "/add", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(jobOrder)
    })
        .then(function (response) {
            return response.text().then(function (text) {
                console.log("HTTP Status:", response.status);
                console.log("Server Response:", text);

                if (!response.ok) {
                    throw new Error(
                        "HTTP " + response.status + ": " + text
                    );
                }

                return text;
            });
        })
        .then(function (message) {
            // Do not show success if the server returned a failure message.
            if (/not added|not created|failed|error/i.test(message)) {
                throw new Error(message);
            }

            showSuccess("Job Order created successfully!");
            alert(message || "Job Order created successfully!");

            const form = document.getElementById("jobOrderForm");

            if (form) {
                form.reset();
            }

            // Restore worker dropdown after resetting the form
            loadWorkers();

            if (statusElement) {
                statusElement.value = "Pending";
            }
        })
        .catch(function (error) {
            console.error("CREATE JOB ERROR:", error);

            showError(
                "Job Order could not be created.\n" + error.message
            );

            alert(
                "Job Order could not be created.\n\n" + error.message
            );
        })
        .finally(function () {
            buttonElement.disabled = false;
            buttonElement.innerHTML =
                '<i class="fa-solid fa-circle-plus me-2"></i>' +
                'Create Job Order';
        });
}

// ==========================================================
// 3. SUCCESS MESSAGE
// ==========================================================

function showSuccess(message) {
    const box = document.getElementById("messageBox");

    if (!box) {
        console.log(message);
        return;
    }

    box.textContent = message;
    box.className = "success-message";
    box.style.display = "block";
}

// ==========================================================
// 4. ERROR MESSAGE
// ==========================================================

function showError(message) {
    const box = document.getElementById("messageBox");

    if (!box) {
        console.error(message);
        return;
    }

    box.textContent = message;
    box.className = "error-message";
    box.style.display = "block";
}

// ==========================================================
// 5. HIDE MESSAGE
// ==========================================================

function hideMessage() {
    const box = document.getElementById("messageBox");

    if (!box) {
        return;
    }

    box.textContent = "";
    box.className = "";
    box.style.display = "none";
}

// ==========================================================
// 6. PAGE INITIALISATION
// ==========================================================

document.addEventListener("DOMContentLoaded", function () {
    console.log("Add Job Order page initialised.");

    loadWorkers();

    const createButton = document.getElementById("createJobBtn");

    if (createButton) {
        // The JSP already uses onclick="validateJobOrder()".
        // Do not attach another click listener here.
        console.log("Create Job Order button found.");
    }
});
