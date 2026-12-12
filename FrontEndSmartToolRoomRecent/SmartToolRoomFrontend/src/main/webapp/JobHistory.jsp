
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Worker Job History</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body{background:#f4f6f8;font-family:Arial,sans-serif}
.header{background:#07552f;color:white;padding:18px 25px}
.panel{background:white;padding:22px;margin-top:25px;border-radius:10px;box-shadow:0 2px 8px #ddd}
</style>
</head>
<body>
<header class="header"><h4>Worker Job History</h4></header>

<div class="container-fluid px-4">
<div class="panel">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <h5>My Job History</h5>
        <div class="d-flex gap-2">
            <select id="filter" class="form-select form-select-sm" onchange="renderJobs()">
                <option value="all">All Jobs</option>
                <option value="completed">Completed</option>
                <option value="in progress">In Progress</option>
                <option value="pending">Pending / Assigned</option>
            </select>
            <button class="btn btn-outline-success btn-sm" onclick="loadJobs()">Refresh</button>
        </div>
    </div>

    <div id="message" class="alert d-none"></div>

    <div class="table-responsive">
    <table class="table table-bordered table-hover align-middle">
        <thead class="table-light">
        <tr>
            <th>Job ID</th>
            <th>Job Name</th>
            <th>Quantity</th>
            <th>Order Date</th>
            <th>Start Date</th>
            <th>Completion Date</th>
            <th>Status</th>
        </tr>
        </thead>
        <tbody id="jobs">
        <tr><td colspan="7" class="text-center">Loading history...</td></tr>
        </tbody>
    </table>
    </div>

    <a href="WorkerDashboard.jsp" class="btn btn-success mt-3">Back to Dashboard</a>
</div>
</div>

<script>
const API = "http://localhost:8082";
let allJobs = [];

function norm(s) {
    return String(s || "").trim().toLowerCase()
        .replace(/[_-]+/g, " ").replace(/\s+/g, " ");
}

function dateOnly(value) {
    return value ? String(value).substring(0, 10) : "—";
}

function showError(text) {
    const el = document.getElementById("message");
    el.textContent = text;
    el.className = "alert alert-danger";
}

async function loadJobs() {
    const tbody = document.getElementById("jobs");
    tbody.innerHTML =
        '<tr><td colspan="7" class="text-center">Loading history...</td></tr>';
    document.getElementById("message").className = "alert d-none";

    try {
        const response = await fetch(API + "/worker/my-jobs", {
            method: "GET",
            credentials: "include",
            headers: {"Accept": "application/json"}
        });

        if (response.status === 401 || response.status === 403) {
            window.location.replace("WorkerLogin.jsp");
            return;
        }
        if (!response.ok) throw new Error("HTTP " + response.status);

        allJobs = await response.json();
        if (!Array.isArray(allJobs)) throw new Error("Invalid jobs response");

        renderJobs();
    } catch (e) {
        console.error(e);
        tbody.innerHTML =
            '<tr><td colspan="7" class="text-center">Unable to load job history.</td></tr>';
        showError("History load failed: " + e.message);
    }
}

function renderJobs() {
    const tbody = document.getElementById("jobs");
    tbody.innerHTML = "";

    const filter = document.getElementById("filter").value;

    const filtered = allJobs.filter(job => {
        const status = norm(job.status);

        if (filter === "all") return true;
        if (filter === "pending") {
            return status === "pending" || status === "assigned";
        }
        return status === filter;
    });

    if (!filtered.length) {
        tbody.innerHTML =
            '<tr><td colspan="7" class="text-center">No matching jobs found.</td></tr>';
        return;
    }

    filtered.forEach(job => {
        const tr = document.createElement("tr");

        [
            "JOB" + job.job_id,
            job.job_name,
            job.quantity,
            dateOnly(job.order_date),
            dateOnly(job.start_date),
            dateOnly(job.complete_date),
            job.status
        ].forEach(value => {
            const td = document.createElement("td");
            td.textContent = value == null || value === "" ? "—" : value;
            tr.appendChild(td);
        });

        tbody.appendChild(tr);
    });
}

document.addEventListener("DOMContentLoaded", loadJobs);
</script>
</body>
</html>
