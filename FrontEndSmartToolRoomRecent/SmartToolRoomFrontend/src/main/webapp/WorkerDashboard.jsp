
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Worker Dashboard | Tool Room Management System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
:root {
    --green: #087443;
    --dark-green: #07552f;
    --light-bg: #f4f6f8;
    --border: #e0e6e9;
}
* { box-sizing: border-box; }
body {
    margin: 0;
    background: var(--light-bg);
    font-family: Arial, Helvetica, sans-serif;
    color: #20252b;
    font-size: 15px;
}
.layout { display: flex; min-height: 100vh; }
.sidebar {
    width: 238px;
    min-width: 238px;
    background: var(--dark-green);
    color: white;
    min-height: 100vh;
    padding: 18px 14px;
}
.brand {
    border-bottom: 1px solid rgba(255,255,255,.25);
    padding: 5px 7px 20px;
    margin-bottom: 20px;
}
.brand i { font-size: 29px; }
.brand-title { font-weight: bold; font-size: 16px; line-height: 1.4; }
.brand-subtitle { font-size: 11px; }
.profile {
    display: flex;
    align-items: center;
    gap: 12px;
    margin: 16px 7px 24px;
}
.profile-icon {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    background: #e2f5e9;
    color: var(--dark-green);
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
}
.profile-name { font-weight: bold; overflow-wrap: anywhere; }
.profile-role { font-size: 13px; color: #e0f0e6; margin-top: 3px; }
.menu-link {
    display: flex;
    gap: 12px;
    align-items: center;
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
    background: var(--dark-green);
    color: white;
    min-height: 48px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding: 10px 22px;
}
.topbar-title { font-weight: bold; font-size: 15px; }
.topbar-right { display: flex; gap: 12px; align-items: center; }
.content { padding: 24px; }
.page-title {
    font-size: 26px;
    font-weight: 700;
    margin: 0 0 22px;
    color: #17212b;
}
.summary-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 16px;
    margin-bottom: 22px;
}
.summary-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 10px;
    min-height: 120px;
    padding: 18px;
    display: flex;
    align-items: flex-start;
    gap: 13px;
    box-shadow: 0 2px 7px rgba(0,0,0,.025);
}
.summary-icon {
    width: 43px;
    height: 43px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    flex-shrink: 0;
}
.icon-green { background: #168747; }
.icon-orange { background: #ed781a; }
.icon-blue { background: #3976cf; }
.icon-purple { background: #7542ad; }
.summary-label { font-size: 14px; color: #555e68; }
.summary-value { font-size: 28px; font-weight: 700; margin: 6px 0; }
.view-link { color: #168747; font-size: 12px; text-decoration: none; }
.bottom-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.6fr) minmax(260px, 1fr);
    gap: 18px;
    align-items: start;
}
.panel {
    background: white;
    border: 1px solid var(--border);
    border-radius: 10px;
    overflow: hidden;
    min-width: 0;
    box-shadow: 0 2px 7px rgba(0,0,0,.025);
}
.panel-header {
    padding: 16px;
    border-bottom: 1px solid var(--border);
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    min-height: 55px;
}
.panel-title { font-weight: bold; font-size: 16px; }
.small-btn {
    font-size: 12px;
    padding: 8px 12px;
    border: 1px solid #168747;
    color: #168747;
    background: white;
    border-radius: 5px;
    cursor: pointer;
}
.small-btn:hover { background: #e8f5ed; }
.table-wrap { overflow-x: auto; }
table { width: 100%; border-collapse: collapse; white-space: nowrap; }
th, td {
    padding: 14px 11px;
    text-align: left;
    border-bottom: 1px solid #edf0f2;
    font-size: 13px;
}
th { background: #fafbfc; font-weight: 700; color: #343c45; }
tbody tr:hover { background: #f8fbf9; }
.status {
    display: inline-block;
    padding: 5px 8px;
    border-radius: 4px;
    font-size: 11px;
    font-weight: bold;
}
.status-pending { background: #fff0d9; color: #a65d00; }
.status-assigned { background: #e0edff; color: #2259a7; }
.status-progress { background: #d9f3e1; color: #168044; }
.status-completed { background: #dce9ff; color: #2860ae; }
.status-other { background: #eee; color: #555; }
.action-btn {
    border: 0;
    border-radius: 4px;
    padding: 8px 12px;
    font-size: 12px;
    color: white;
    background: var(--green);
    cursor: pointer;
}
.action-btn:hover { background: var(--dark-green); }
.action-btn:disabled { opacity: .6; cursor: not-allowed; }
.empty { text-align: center; padding: 25px; color: #777; }
.chart-area {
    padding: 20px;
    display: flex;
    flex-direction: column;
    align-items: center;
}
.chart-box { width: 205px; height: 190px; max-width: 100%; }
.legend { width: 100%; margin-top: 15px; }
.legend-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px 4px;
    font-size: 13px;
}
.legend-left { display: flex; align-items: center; gap: 8px; }
.dot { width: 9px; height: 9px; border-radius: 50%; display: inline-block; }
#message { margin-bottom: 15px; font-size: 14px; }

@media(max-width:1100px) {
    .sidebar { width: 200px; min-width: 200px; }
    .content { padding: 16px; }
    .summary-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
    .bottom-grid { grid-template-columns: 1fr; }
}
@media(max-width:520px) {
    .sidebar { width: 115px; min-width: 115px; padding: 8px 5px; }
    .brand-title { font-size: 10px; }
    .brand-subtitle { font-size: 8px; }
    .menu-link { font-size: 10px; gap: 5px; padding: 9px 4px; }
    .profile { flex-direction: column; align-items: flex-start; }
    .profile-name { font-size: 11px; }
    .profile-role { font-size: 10px; }
    .summary-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 8px; }
    .summary-card { padding: 10px; min-height: 95px; gap: 7px; }
    .summary-icon { width: 30px; height: 30px; font-size: 12px; }
    .summary-label { font-size: 11px; }
    .summary-value { font-size: 22px; }
    .content { padding: 10px; }
    .page-title { font-size: 21px; }
    .topbar { padding: 10px; }
    .topbar-title { font-size: 10px; }
    .chart-box { width: 170px; height: 160px; }
}
</style>
</head>

<body>
<div class="layout">

    <aside class="sidebar">
        <div class="brand">
            <div class="d-flex align-items-center gap-2">
                <i class="fa-solid fa-house-gear"></i>
                <div>
                    <div class="brand-title">TOOL ROOM</div>
                    <div class="brand-subtitle">MANAGEMENT SYSTEM</div>
                </div>
            </div>
        </div>

        <div class="profile">
            <div class="profile-icon"><i class="fa-solid fa-user-gear"></i></div>
            <div>
                <div class="profile-name" id="sidebarWorkerName">Worker</div>
                <div class="profile-role">Worker</div>
            </div>
        </div>

        <a class="menu-link active" href="WorkerDashboard.jsp">
            <i class="fa-solid fa-gauge"></i><span>Dashboard</span>
        </a>
        <a class="menu-link" href="MyJobs.jsp">
            <i class="fa-solid fa-list-check"></i><span>My Jobs</span>
        </a>
        <a class="menu-link" href="UpdateJobStatus.jsp">
            <i class="fa-solid fa-rotate"></i><span>Update Job Status</span>
        </a>
        <a class="menu-link" href="JobHistory.jsp">
            <i class="fa-solid fa-clock-rotate-left"></i><span>Job History</span>
        </a>
        <a class="menu-link" href="WorkerProfile.jsp">
            <i class="fa-solid fa-user"></i><span>Profile</span>
        </a>
        <a class="menu-link" href="#" onclick="logout(event)">
            <i class="fa-solid fa-right-from-bracket"></i><span>Logout</span>
        </a>
    </aside>

    <main class="main">
        <header class="topbar">
            <span class="topbar-title">TOOL ROOM MANAGEMENT SYSTEM</span>
            <div class="topbar-right">
                <i class="fa-regular fa-bell"></i>
                <span><i class="fa-solid fa-circle-user"></i>
                    <span id="topWorkerName">Worker</span>
                </span>
            </div>
        </header>

        <section class="content">
            <h1 class="page-title">Worker Dashboard</h1>
            <div id="message" class="alert d-none" role="alert"></div>

            <div class="summary-grid">
                <div class="summary-card">
                    <div class="summary-icon icon-green"><i class="fa-solid fa-briefcase"></i></div>
                    <div>
                        <div class="summary-label">Assigned Jobs</div>
                        <div class="summary-value" id="assignedCount">0</div>
                        <a href="#jobsPanel" class="view-link">View Details</a>
                    </div>
                </div>
                <div class="summary-card">
                    <div class="summary-icon icon-orange"><i class="fa-solid fa-spinner"></i></div>
                    <div>
                        <div class="summary-label">In Progress</div>
                        <div class="summary-value" id="progressCount">0</div>
                        <a href="#jobsPanel" class="view-link">View Details</a>
                    </div>
                </div>
                <div class="summary-card">
                    <div class="summary-icon icon-blue"><i class="fa-solid fa-circle-check"></i></div>
                    <div>
                        <div class="summary-label">Completed Jobs</div>
                        <div class="summary-value" id="completedCount">0</div>
                        <a href="#jobsPanel" class="view-link">View Details</a>
                    </div>
                </div>
                <div class="summary-card">
                    <div class="summary-icon icon-purple"><i class="fa-solid fa-list-ol"></i></div>
                    <div>
                        <div class="summary-label">Today's Tasks</div>
                        <div class="summary-value" id="todayCount">0</div>
                        <a href="#jobsPanel" class="view-link">View Details</a>
                    </div>
                </div>
            </div>

            <div class="bottom-grid">
                <div class="panel" id="jobsPanel">
                    <div class="panel-header">
                        <span class="panel-title">My Assigned Jobs</span>
                        <button class="small-btn" type="button" onclick="loadWorkerJobs()">
                            <i class="fa-solid fa-rotate"></i> Refresh
                        </button>
                    </div>
                    <div class="table-wrap">
                        <table>
                            <thead>
                                <tr>
                                    <th>Job ID</th>
                                    <th>Part Name</th>
                                    <th>Customer</th>
                                    <th>Status</th>
                                    <th>Start Date</th>
                                    <th>End Date</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody id="jobsTableBody">
                                <tr><td colspan="7" class="empty">Loading jobs...</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-header">
                        <span class="panel-title">Job Status Summary</span>
                    </div>
                    <div class="chart-area">
                        <div class="chart-box">
                            <canvas id="jobStatusChart"></canvas>
                        </div>
                        <div class="legend">
                            <div class="legend-item">
                                <span class="legend-left"><span class="dot" style="background:#3976cf"></span>Pending / Assigned</span>
                                <strong id="pendingPercent">0%</strong>
                            </div>
                            <div class="legend-item">
                                <span class="legend-left"><span class="dot" style="background:#f0ad24"></span>In Progress</span>
                                <strong id="progressPercent">0%</strong>
                            </div>
                            <div class="legend-item">
                                <span class="legend-left"><span class="dot" style="background:#28a745"></span>Completed</span>
                                <strong id="completedPercent">0%</strong>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>
</div>

<script>
"use strict";

const API_BASE_URL = "http://localhost:8082";
let workerJobs = [];
let statusChart = null;
let isUpdatingJob = false;

function normalizeStatus(status) {
    return String(status || "")
        .trim()
        .toLowerCase()
        .replace(/[_-]+/g, " ")
        .replace(/\s+/g, " ");
}

function isPendingOrAssigned(status) {
    const value = normalizeStatus(status);
    return value === "pending" || value === "assigned";
}

function isInProgress(status) {
    return normalizeStatus(status) === "in progress";
}

function isCompleted(status) {
    return normalizeStatus(status) === "completed";
}

function showMessage(text, type) {
    const element = document.getElementById("message");
    element.textContent = text;
    element.className = "alert alert-" + type;
}

function hideMessage() {
    const element = document.getElementById("message");
    element.textContent = "";
    element.className = "alert d-none";
}

async function loadWorkerJobs() {
    const tbody = document.getElementById("jobsTableBody");
    tbody.innerHTML =
        '<tr><td colspan="7" class="empty">Loading jobs...</td></tr>';
    hideMessage();

    try {
        const response = await fetch(API_BASE_URL + "/worker/my-jobs", {
            method: "GET",
            credentials: "include",
            headers: { "Accept": "application/json" }
        });

        if (response.status === 401 || response.status === 403) {
            window.location.replace("WorkerLogin.jsp");
            return;
        }

        if (!response.ok) {
            throw new Error("Jobs API returned HTTP " + response.status);
        }

        const data = await response.json();

        if (!Array.isArray(data)) {
            throw new Error("Backend response is not a jobs array.");
        }

        console.log("Assigned jobs received:", data);
        workerJobs = data;

        await loadWorkerProfile();
        renderSummary();
        renderJobs();

    } catch (error) {
        console.error("Dashboard loading error:", error);
        tbody.innerHTML =
            '<tr><td colspan="7" class="empty text-danger">Unable to load jobs.</td></tr>';
        showMessage("Unable to load jobs: " + error.message, "danger");
    }
}

async function loadWorkerProfile() {
    try {
        const response = await fetch(API_BASE_URL + "/worker/auth/me", {
            method: "POST",
            credentials: "include",
            headers: { "Accept": "application/json" }
        });

        if (response.status === 401 || response.status === 403) {
            window.location.replace("WorkerLogin.jsp");
            return;
        }

        if (!response.ok) {
            throw new Error("Profile API returned HTTP " + response.status);
        }

        const data = await response.json();

        if (data && data.success === false) {
            window.location.replace("WorkerLogin.jsp");
            return;
        }

        const workerName = data.worker_name || data.username || "Worker";
        document.getElementById("sidebarWorkerName").textContent = workerName;
        document.getElementById("topWorkerName").textContent = workerName;

    } catch (error) {
        console.error("Profile loading error:", error);
    }
}

function getDateOnly(value) {
    if (!value || value === "null") return "";
    return String(value).substring(0, 10);
}

function formatDate(value) {
    return getDateOnly(value) || "—";
}

function renderSummary() {
    const pending = workerJobs.filter(
        job => isPendingOrAssigned(job.status)
    ).length;

    const progress = workerJobs.filter(
        job => isInProgress(job.status)
    ).length;

    const completed = workerJobs.filter(
        job => isCompleted(job.status)
    ).length;

    const today = new Date();
    const todayISO =
        today.getFullYear() + "-" +
        String(today.getMonth() + 1).padStart(2, "0") + "-" +
        String(today.getDate()).padStart(2, "0");

    const todayTasks = workerJobs.filter(job =>
        getDateOnly(job.order_date) === todayISO ||
        getDateOnly(job.start_date) === todayISO
    ).length;

    document.getElementById("assignedCount").textContent = workerJobs.length;
    document.getElementById("progressCount").textContent = progress;
    document.getElementById("completedCount").textContent = completed;
    document.getElementById("todayCount").textContent = todayTasks;

    const total = workerJobs.length;

    document.getElementById("pendingPercent").textContent =
        (total ? Math.round(pending / total * 100) : 0) + "%";
    document.getElementById("progressPercent").textContent =
        (total ? Math.round(progress / total * 100) : 0) + "%";
    document.getElementById("completedPercent").textContent =
        (total ? Math.round(completed / total * 100) : 0) + "%";

    renderChart(pending, progress, completed);
}

function renderChart(pending, progress, completed) {
    const canvas = document.getElementById("jobStatusChart");

    if (typeof Chart === "undefined") {
        console.error("Chart.js did not load.");
        return;
    }

    if (statusChart) statusChart.destroy();

    statusChart = new Chart(canvas, {
        type: "doughnut",
        data: {
            labels: ["Pending / Assigned", "In Progress", "Completed"],
            datasets: [{
                data: [pending, progress, completed],
                backgroundColor: ["#3976cf", "#f0ad24", "#28a745"],
                borderWidth: 2,
                borderColor: "#ffffff"
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            cutout: "62%",
            plugins: { legend: { display: false } }
        }
    });
}

function createCell(row, value) {
    const cell = document.createElement("td");
    cell.textContent =
        value === null || value === undefined || value === ""
            ? "—" : value;
    row.appendChild(cell);
    return cell;
}

function renderJobs() {
    const tbody = document.getElementById("jobsTableBody");
    tbody.innerHTML = "";

    if (workerJobs.length === 0) {
        tbody.innerHTML =
            '<tr><td colspan="7" class="empty">No jobs assigned to this worker.</td></tr>';
        return;
    }

    workerJobs.forEach(job => {
        const row = document.createElement("tr");

        createCell(row, "JOB" + job.job_id);
        createCell(row, job.job_name);
        createCell(row, job.customer_name || job.customer_id);

        const status = normalizeStatus(job.status);
        const statusCell = document.createElement("td");
        const badge = document.createElement("span");
        badge.classList.add("status");

        if (status === "pending") {
            badge.classList.add("status-pending");
        } else if (status === "assigned") {
            badge.classList.add("status-assigned");
        } else if (status === "in progress") {
            badge.classList.add("status-progress");
        } else if (status === "completed") {
            badge.classList.add("status-completed");
        } else {
            badge.classList.add("status-other");
        }

        badge.textContent = job.status || "UNKNOWN";
        statusCell.appendChild(badge);
        row.appendChild(statusCell);

        createCell(row, formatDate(job.start_date));
        createCell(row, formatDate(job.complete_date));

        const actionCell = document.createElement("td");

        if (isPendingOrAssigned(job.status)) {
            const button = document.createElement("button");
            button.type = "button";
            button.className = "action-btn";
            button.textContent = "Start";
            button.onclick = () => updateJobStatus(job.job_id, "IN_PROGRESS");
            actionCell.appendChild(button);

        } else if (isInProgress(job.status)) {
            const button = document.createElement("button");
            button.type = "button";
            button.className = "action-btn";
            button.textContent = "Complete";
            button.onclick = () => updateJobStatus(job.job_id, "COMPLETED");
            actionCell.appendChild(button);

        } else {
            actionCell.textContent = "—";
        }

        row.appendChild(actionCell);
        tbody.appendChild(row);
    });
}

async function updateJobStatus(jobId, newStatus) {
    if (isUpdatingJob) return;
    if (!confirm("Change job status to " + newStatus + "?")) return;

    isUpdatingJob = true;
    hideMessage();

    try {
        const response = await fetch(
            API_BASE_URL + "/joborder/status/" +
            encodeURIComponent(jobId) +
            "?status=" + encodeURIComponent(newStatus),
            {
                method: "PUT",
                credentials: "include",
                headers: { "Accept": "application/json" }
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
                (errorText ? " - " + errorText : "")
            );
        }

        showMessage("Job status updated successfully.", "success");
        await loadWorkerJobs();

    } catch (error) {
        console.error("Status update error:", error);
        showMessage("Status update failed: " + error.message, "danger");

    } finally {
        isUpdatingJob = false;
    }
}

async function logout(event) {
    event.preventDefault();

    try {
        const response = await fetch(API_BASE_URL + "/worker/auth/logout", {
            method: "POST",
            credentials: "include"
        });

        if (!response.ok) {
            console.warn("Logout returned HTTP", response.status);
        }
    } catch (error) {
        console.error("Logout error:", error);
    } finally {
        window.location.replace("WorkerLogin.jsp");
    }
}

document.addEventListener("DOMContentLoaded", loadWorkerJobs);
</script>
</body>
</html>