
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Update Job Status | Tool Room Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
body {
    background: #f4f6f8;
    font-family: Arial, sans-serif;
    color: #212529;
}
.header {
    background: #07552f;
    color: white;
    padding: 18px 25px;
}
.panel {
    background: white;
    padding: 22px;
    margin-top: 25px;
    border-radius: 10px;
    box-shadow: 0 2px 8px #ddd;
}
.btn-green {
    background: #087443;
    color: white;
    border: none;
}
.btn-green:hover {
    background: #07552f;
    color: white;
}
.status-badge {
    display: inline-block;
    padding: 6px 10px;
    border-radius: 5px;
    font-size: 12px;
    font-weight: bold;
}
.status-completed {
    color: #084298;
    background: #dbeafe;
}
.status-progress {
    color: #146c43;
    background: #d1f2df;
}
.status-pending {
    color: #856404;
    background: #fff3cd;
}
</style>
</head>

<body>

<header class="header">
    <h4 class="mb-1">Tool Room Management System</h4>
    <div>Update Job Status</div>
</header>

<div class="container-fluid px-4 pb-4">
    <div class="panel">

        <div class="d-flex flex-wrap justify-content-between
                    align-items-center gap-2 mb-3">
            <h5 class="mb-0">My Assigned Jobs</h5>

            <button type="button"
                    class="btn btn-outline-success btn-sm"
                    id="refreshButton"
                    onclick="loadJobs()">
                &#8635; Refresh
            </button>
        </div>

        <div id="message" class="alert d-none" role="alert"></div>

        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Job ID</th>
                        <th>Job Name</th>
                        <th>Quantity</th>
                        <th>Order Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody id="jobs">
                    <tr>
                        <td colspan="6" class="text-center">
                            Loading jobs...
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <a href="WorkerDashboard.jsp" class="btn btn-green mt-3">
            Back to Dashboard
        </a>
    </div>
</div>

<script>
"use strict";

const API = "http://localhost:8082";
let jobs = [];
let updating = false;

function normalizeStatus(value) {
    return String(value || "")
        .trim()
        .toLowerCase()
        .replace(/[_-]+/g, " ")
        .replace(/\s+/g, " ");
}

function showMessage(text, type) {
    const element = document.getElementById("message");
    element.textContent = text;
    element.className = "alert alert-" + type;
    element.classList.remove("d-none");
}

function hideMessage() {
    const element = document.getElementById("message");
    element.textContent = "";
    element.className = "alert d-none";
}

function displayValue(value) {
    return value === null || value === undefined || value === ""
        ? "—"
        : String(value);
}

async function loadJobs() {
    const tbody = document.getElementById("jobs");
    const refreshButton = document.getElementById("refreshButton");

    tbody.innerHTML =
        '<tr><td colspan="6" class="text-center">Loading jobs...</td></tr>';

    hideMessage();
    refreshButton.disabled = true;

    try {
        const response = await fetch(API + "/worker/my-jobs", {
            method: "GET",
            credentials: "include",
            headers: {
                "Accept": "application/json"
            }
        });

        if (response.status === 401 || response.status === 403) {
            window.location.replace("WorkerLogin.jsp");
            return;
        }

        if (!response.ok) {
            throw new Error("Jobs API returned HTTP " + response.status);
        }

        jobs = await response.json();

        if (!Array.isArray(jobs)) {
            throw new Error("API response is not a JSON array.");
        }

        renderJobs();

    } catch (error) {
        console.error("Load jobs error:", error);

        tbody.innerHTML =
            '<tr><td colspan="6" class="text-center text-danger">' +
            'Unable to load jobs. Please check backend/API.</td></tr>';

        showMessage(
            "Jobs load failed: " + error.message +
            ". Backend port 8082 ani /worker/my-jobs endpoint check kara.",
            "danger"
        );
    } finally {
        refreshButton.disabled = false;
    }
}

function renderJobs() {
    const tbody = document.getElementById("jobs");
    tbody.replaceChildren();

    if (jobs.length === 0) {
        const tr = document.createElement("tr");
        const td = document.createElement("td");

        td.colSpan = 6;
        td.className = "text-center";
        td.textContent = "No jobs assigned to this worker.";

        tr.appendChild(td);
        tbody.appendChild(tr);
        return;
    }

    jobs.forEach(function(job) {
        const tr = document.createElement("tr");

        function addCell(value) {
            const td = document.createElement("td");
            td.textContent = displayValue(value);
            tr.appendChild(td);
        }

        addCell("JOB" + displayValue(job.job_id));
        addCell(job.job_name);
        addCell(job.quantity);
        addCell(job.order_date ? String(job.order_date).substring(0, 10) : "—");

        const statusCell = document.createElement("td");
        const badge = document.createElement("span");
        const status = normalizeStatus(job.status);

        badge.className = "status-badge";

        if (status === "completed") {
            badge.classList.add("status-completed");
        } else if (status === "in progress") {
            badge.classList.add("status-progress");
        } else {
            badge.classList.add("status-pending");
        }

        badge.textContent = displayValue(job.status);
        statusCell.appendChild(badge);
        tr.appendChild(statusCell);

        const actionCell = document.createElement("td");

        if (status === "pending" || status === "assigned") {
            const startButton = document.createElement("button");

            startButton.type = "button";
            startButton.className = "btn btn-green btn-sm";
            startButton.textContent = "Start";

            startButton.addEventListener("click", function() {
                updateStatus(job.job_id, "IN_PROGRESS");
            });

            actionCell.appendChild(startButton);

        } else if (status === "in progress") {
            const completeButton = document.createElement("button");

            completeButton.type = "button";
            completeButton.className = "btn btn-success btn-sm";
            completeButton.textContent = "Complete";

            completeButton.addEventListener("click", function() {
                updateStatus(job.job_id, "COMPLETED");
            });

            actionCell.appendChild(completeButton);

        } else {
            actionCell.textContent = "No action";
        }

        tr.appendChild(actionCell);
        tbody.appendChild(tr);
    });
}

async function updateStatus(jobId, newStatus) {
    if (updating) {
        return;
    }

    if (!confirm("Are you sure you want to change the status to "
                 + newStatus + "?")) {
        return;
    }

    updating = true;
    hideMessage();

    try {
        const response = await fetch(
            API + "/joborder/status/" + encodeURIComponent(jobId)
            + "?status=" + encodeURIComponent(newStatus),
            {
                method: "PUT",
                credentials: "include",
                headers: {
                    "Accept": "application/json"
                }
            }
        );

        if (response.status === 401 || response.status === 403) {
            window.location.replace("WorkerLogin.jsp");
            return;
        }

        if (!response.ok) {
            const errorText = await response.text();
            throw new Error(
                "HTTP " + response.status +
                (errorText ? ": " + errorText : "")
            );
        }

        showMessage("Job status updated successfully.", "success");
        await loadJobs();

    } catch (error) {
        console.error("Update status error:", error);

        showMessage(
            "Status update failed: " + error.message,
            "danger"
        );

    } finally {
        updating = false;
    }
}

document.addEventListener("DOMContentLoaded", loadJobs);
</script>

</body>
</html>
