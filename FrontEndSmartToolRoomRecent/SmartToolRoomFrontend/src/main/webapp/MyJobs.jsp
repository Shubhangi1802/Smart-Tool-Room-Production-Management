
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>My Jobs | Tool Room Management System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
      rel="stylesheet">

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: Arial, Helvetica, sans-serif;
    background: #f4f6f8;
    color: #20252b;
    font-size: 15px;
}

.layout { display: flex; min-height: 100vh; }

.sidebar {
    width: 230px;
    min-width: 230px;
    background: #07552f;
    color: white;
    padding: 18px 14px;
}

.brand {
    border-bottom: 1px solid #39775a;
    padding: 5px 7px 20px;
    margin-bottom: 20px;
}

.brand-title { font-weight: bold; font-size: 16px; }
.brand-subtitle { font-size: 11px; }

.profile {
    display: flex;
    align-items: center;
    gap: 12px;
    margin: 18px 7px 24px;
}

.profile-icon {
    height: 42px;
    width: 42px;
    border-radius: 50%;
    background: #e2f5e9;
    color: #07552f;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-shrink: 0;
}

.profile-name { font-weight: bold; font-size: 15px; }
.profile-role { font-size: 13px; margin-top: 3px; }

.menu-link {
    display: flex;
    align-items: center;
    gap: 12px;
    color: white;
    text-decoration: none;
    padding: 13px 11px;
    margin: 6px 0;
    border-radius: 5px;
    font-size: 14px;
}

.menu-link i { width: 18px; text-align: center; }

.menu-link:hover, .menu-link.active {
    background: #35b956;
    color: white;
}

.main { flex: 1; min-width: 0; }

.topbar {
    min-height: 48px;
    background: #07552f;
    color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 22px;
    font-size: 14px;
}

.topbar-title { font-weight: bold; }

.content { padding: 24px; }

.page-title {
    font-size: 27px;
    font-weight: bold;
    margin-bottom: 7px;
}

.subtitle {
    color: #697586;
    margin-bottom: 22px;
    font-size: 15px;
}

.panel {
    background: white;
    border: 1px solid #e0e6e9;
    border-radius: 10px;
    overflow: hidden;
}

.panel-header {
    padding: 16px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid #e0e6e9;
}

.panel-title { font-size: 17px; font-weight: bold; }

.btn-refresh {
    background: white;
    border: 1px solid #168747;
    color: #168747;
    border-radius: 5px;
    padding: 9px 13px;
    font-size: 13px;
}

.btn-refresh:hover { background: #e8f5ed; }

.filter-bar {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    padding: 16px;
    border-bottom: 1px solid #e0e6e9;
}

.filter-bar input, .filter-bar select {
    padding: 10px 12px;
    border: 1px solid #d8dee5;
    border-radius: 6px;
    font-size: 14px;
    background: white;
}

.filter-bar input { flex: 1; min-width: 180px; }

.table-wrap { width: 100%; overflow-x: auto; }

table {
    width: 100%;
    border-collapse: collapse;
    white-space: nowrap;
}

th, td {
    padding: 15px 12px;
    text-align: left;
    border-bottom: 1px solid #edf0f2;
    font-size: 14px;
}

th {
    background: #fafbfc;
    font-weight: bold;
    color: #343c45;
}

tbody tr:hover { background: #f8fbf9; }

.status {
    display: inline-block;
    padding: 6px 9px;
    border-radius: 5px;
    font-size: 11px;
    font-weight: bold;
}

.status-pending { background: #fff0d9; color: #a65d00; }
.status-assigned { background: #e0edff; color: #2259a7; }
.status-progress { background: #d9f3e1; color: #168044; }
.status-completed { background: #dce9ff; color: #2860ae; }

.action-btn {
    border: none;
    border-radius: 4px;
    padding: 9px 13px;
    background: #087443;
    color: white;
    font-size: 13px;
    cursor: pointer;
}

.action-btn:hover { background: #07552f; }
.action-btn:disabled { opacity: 0.6; cursor: wait; }

.empty {
    text-align: center;
    padding: 30px;
    color: #697586;
}

@media(max-width: 800px) {
    .sidebar { width: 185px; min-width: 185px; }
    .content { padding: 15px; }
}

@media(max-width: 520px) {
    .sidebar { width: 125px; min-width: 125px; padding: 8px 5px; }
    .menu-link { font-size: 11px; gap: 5px; padding: 10px 5px; }
    .brand-title { font-size: 11px; }
    .brand-subtitle { font-size: 8px; }
    .profile { flex-direction: column; align-items: flex-start; }
    .content { padding: 10px; }
    .page-title { font-size: 22px; }
}
</style>
</head>

<body>
<div class="layout">

    <aside class="sidebar">
        <div class="brand">
            <div class="d-flex align-items-center gap-2">
                <i class="fa-solid fa-house-gear fa-2x"></i>
                <div>
                    <div class="brand-title">TOOL ROOM</div>
                    <div class="brand-subtitle">MANAGEMENT SYSTEM</div>
                </div>
            </div>
        </div>

        <div class="profile">
            <div class="profile-icon">
                <i class="fa-solid fa-user-gear"></i>
            </div>
            <div>
                <div class="profile-name" id="workerName">Worker</div>
                <div class="profile-role">Worker</div>
            </div>
        </div>

        <a class="menu-link" href="WorkerDashboard.jsp">
            <i class="fa-solid fa-gauge"></i> Dashboard
        </a>

        <a class="menu-link active" href="MyJobs.jsp">
            <i class="fa-solid fa-list-check"></i> My Jobs
        </a>

        <a class="menu-link" href="WorkerDashboard.jsp#jobsPanel">
            <i class="fa-solid fa-rotate"></i> Update Job Status
        </a>

        <a class="menu-link" href="WorkerDashboard.jsp#jobsPanel">
            <i class="fa-solid fa-clock-rotate-left"></i> Job History
        </a>

        <a class="menu-link" href="WorkerDashboard.jsp">
            <i class="fa-solid fa-user"></i> Profile
        </a>

        <a class="menu-link" href="#" onclick="logout(event)">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </aside>

    <main class="main">
        <header class="topbar">
            <span class="topbar-title">TOOL ROOM MANAGEMENT SYSTEM</span>
            <span>
                <i class="fa-solid fa-circle-user"></i>
                <span id="topWorkerName">Worker</span>
            </span>
        </header>

        <section class="content">
            <h1 class="page-title">My Jobs</h1>
            <p class="subtitle">
                View your assigned jobs and update their progress.
            </p>

            <div id="message" class="alert d-none" role="alert"></div>

            <div class="panel">
                <div class="panel-header">
                    <span class="panel-title">
                        <i class="fa-solid fa-list-check text-success"></i>
                        My Assigned Jobs
                    </span>

                    <button type="button" class="btn-refresh" id="refreshButton"
                            onclick="loadJobs()">
                        <i class="fa-solid fa-rotate"></i> Refresh
                    </button>
                </div>

                <div class="filter-bar">
                    <input type="text" id="searchInput"
                           placeholder="Search by job name or job ID..."
                           oninput="renderJobs()">

                    <select id="statusFilter" onchange="renderJobs()">
                        <option value="all">All Statuses</option>
                        <option value="pending">Pending</option>
                        <option value="assigned">Assigned</option>
                        <option value="in progress">In Progress</option>
                        <option value="completed">Completed</option>
                    </select>
                </div>

                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Job ID</th>
                                <th>Part Name</th>
                                <th>Quantity</th>
                                <th>Customer</th>
                                <th>Order Date</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody id="jobsTableBody">
                            <tr>
                                <td colspan="7" class="empty">Loading jobs...</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </section>
    </main>
</div>

<script>
"use strict";

const API_BASE_URL = "http://localhost:8082";
let WORKER_ID = null;
let allJobs = [];

function normalizeStatus(status) {
    return String(status || "")
        .trim()
        .toLowerCase()
        .replace(/[_-]+/g, " ")
        .replace(/\s+/g, " ");
}

function showMessage(text, type) {
    const message = document.getElementById("message");
    message.textContent = text;
    message.className = "alert alert-" + type;
}

function hideMessage() {
    const message = document.getElementById("message");
    message.textContent = "";
    message.className = "alert d-none";
}

function setWorkerName(name) {
    document.getElementById("workerName").textContent = name;
    document.getElementById("topWorkerName").textContent = name;
}

async function loadJobs() {
    const tbody = document.getElementById("jobsTableBody");
    const refreshButton = document.getElementById("refreshButton");

    tbody.innerHTML =
        '<tr><td colspan="7" class="empty">Loading jobs...</td></tr>';

    refreshButton.disabled = true;
    hideMessage();

    try {
        // Verify the session created by WorkerLoginController.
        const sessionResponse = await fetch(
            API_BASE_URL + "/worker/auth/me",
            {
                method: "POST",
                credentials: "include",
                headers: { "Accept": "application/json" }
            }
        );

        if (sessionResponse.status === 401) {
            showMessage("Login session not found. Please log in again.", "warning");
            tbody.innerHTML =
                '<tr><td colspan="7" class="empty">' +
                'Please login to view your jobs.</td></tr>';
            return;
        }

        const sessionData = await sessionResponse.json();

        if (!sessionResponse.ok) {
            throw new Error(sessionData.message || "Unable to verify login session.");
        }

        WORKER_ID = Number(sessionData.worker_id);

        if (!Number.isInteger(WORKER_ID) || WORKER_ID <= 0) {
            throw new Error("The login session does not contain a valid worker ID.");
        }

        const name =
            sessionData.worker_name || sessionData.username || "Worker";

        setWorkerName(name);

        // Request jobs for the worker identified by the login session.
        const jobsResponse = await fetch(
            API_BASE_URL + "/joborder/worker/" + WORKER_ID,
            {
                method: "GET",
                credentials: "include",
                headers: { "Accept": "application/json" }
            }
        );

        if (!jobsResponse.ok) {
            throw new Error("Failed to load jobs. HTTP " + jobsResponse.status);
        }

        const data = await jobsResponse.json();

        if (!Array.isArray(data)) {
            throw new Error("Unexpected response from the jobs API.");
        }

        allJobs = data;
        renderJobs();

    } catch (error) {
        console.error("My Jobs error:", error);

        tbody.innerHTML =
            '<tr><td colspan="7" class="empty">' +
            'Unable to load assigned jobs.</td></tr>';

        showMessage(
            error.message + " Check backend, CORS and session configuration.",
            "danger"
        );
    } finally {
        refreshButton.disabled = false;
    }
}

function createCell(row, value) {
    const cell = document.createElement("td");

    cell.textContent =
        value === null || value === undefined || value === ""
            ? "—"
            : value;

    row.appendChild(cell);
    return cell;
}

function renderJobs() {
    const tbody = document.getElementById("jobsTableBody");
    tbody.innerHTML = "";

    const search = document.getElementById("searchInput")
        .value.trim().toLowerCase();

    const selectedStatus = document.getElementById("statusFilter").value;

    const filteredJobs = allJobs.filter(function(job) {
        const jobId = String(job.job_id || "");
        const jobName = String(job.job_name || "").toLowerCase();
        const status = normalizeStatus(job.status);

        const matchesSearch =
            jobId.includes(search) ||
            ("job" + jobId).includes(search) ||
            jobName.includes(search);

        const matchesStatus =
            selectedStatus === "all" || status === selectedStatus;

        return matchesSearch && matchesStatus;
    });

    if (filteredJobs.length === 0) {
        tbody.innerHTML =
            '<tr><td colspan="7" class="empty">No matching jobs found.</td></tr>';
        return;
    }

    filteredJobs.forEach(function(job) {
        const row = document.createElement("tr");
        const status = normalizeStatus(job.status);

        createCell(row, "JOB" + job.job_id);
        createCell(row, job.job_name);
        createCell(row, job.quantity);
        createCell(row, job.customer_name || job.customer_id);
        createCell(row, job.order_date);

        const statusCell = document.createElement("td");
        const badge = document.createElement("span");

        badge.className = "status";

        if (status === "pending") {
            badge.classList.add("status-pending");
        } else if (status === "assigned") {
            badge.classList.add("status-assigned");
        } else if (status === "in progress") {
            badge.classList.add("status-progress");
        } else if (status === "completed") {
            badge.classList.add("status-completed");
        }

        badge.textContent = String(job.status || "UNKNOWN").toUpperCase();
        statusCell.appendChild(badge);
        row.appendChild(statusCell);

        const actionCell = document.createElement("td");

        if (status === "pending" || status === "assigned") {
            const button = document.createElement("button");
            button.type = "button";
            button.className = "action-btn";
            button.textContent = "Start";

            button.addEventListener("click", function() {
                updateStatus(job.job_id, "IN_PROGRESS");
            });

            actionCell.appendChild(button);

        } else if (status === "in progress") {
            const button = document.createElement("button");
            button.type = "button";
            button.className = "action-btn";
            button.textContent = "Complete";

            button.addEventListener("click", function() {
                updateStatus(job.job_id, "COMPLETED");
            });

            actionCell.appendChild(button);

        } else {
            actionCell.textContent = "—";
        }

        row.appendChild(actionCell);
        tbody.appendChild(row);
    });
}

async function updateStatus(jobId, status) {
    if (WORKER_ID === null) {
        showMessage("Please login before updating a job.", "warning");
        return;
    }

    if (!confirm("Update JOB" + jobId + " to " + status + "?")) {
        return;
    }

    try {
        const response = await fetch(
            API_BASE_URL + "/joborder/status/" + jobId +
            "?status=" + encodeURIComponent(status),
            {
                method: "PUT",
                credentials: "include"
            }
        );

        if (response.status === 401) {
            showMessage("Session expired. Please login again.", "warning");
            return;
        }

        if (!response.ok) {
            throw new Error("Status update failed. HTTP " + response.status);
        }

        showMessage("Job status updated successfully.", "success");
        await loadJobs();

    } catch (error) {
        console.error("Status update error:", error);
        showMessage(error.message, "danger");
    }
}

async function logout(event) {
    event.preventDefault();

    try {
        await fetch(API_BASE_URL + "/worker/auth/logout", {
            method: "POST",
            credentials: "include"
        });
    } catch (error) {
        console.error("Logout request failed:", error);
    }

    window.location.href = "WorkerLogin.jsp";
}

document.addEventListener("DOMContentLoaded", loadJobs);
</script>

</body>
</html>
