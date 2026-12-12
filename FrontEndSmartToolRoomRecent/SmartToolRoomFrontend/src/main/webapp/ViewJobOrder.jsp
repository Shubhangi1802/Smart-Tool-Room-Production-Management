<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>All Job Orders | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
:root {
    --purple-dark: #24103f;
    --purple: #4a176d;
    --purple-light: #7026a0;
    --orange: #ffb347;
    --page-bg: #f4f5fb;
    --text: #30283a;
}
* { box-sizing: border-box; }
body {
    margin: 0;
    min-height: 100vh;
    font-family: Arial, Helvetica, sans-serif;
    color: var(--text);
    background:
      radial-gradient(circle at top left, rgba(255,138,0,.10), transparent 32%),
      linear-gradient(135deg, #f4f6fb, #eef0f8);
}
.page-wrap { width: 95%; max-width: 1450px; margin: 30px auto 45px; }
.page-card {
    background: #fff; border-radius: 18px; overflow: hidden;
    box-shadow: 0 18px 45px rgba(40,20,70,.13);
    border: 1px solid #ece5f2;
}
.page-header {
    padding: 26px 30px; color: white;
    background: linear-gradient(120deg, var(--purple-dark), var(--purple), var(--purple-light));
    display: flex; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;
}
.heading-wrap { display: flex; align-items: center; gap: 15px; }
.header-icon {
    width: 55px; height: 55px; border-radius: 15px;
    display: grid; place-items: center; font-size: 23px; color: var(--orange);
    background: rgba(255,255,255,.12); border: 1px solid rgba(255,255,255,.2);
}
.page-header h1 { margin: 0; font-size: 25px; font-weight: 750; }
.page-header p { margin: 5px 0 0; color: #e4d9ed; font-size: 13px; }
.header-actions { display: flex; gap: 10px; flex-wrap: wrap; }
.btn-top {
    display: inline-flex; align-items: center; gap: 8px; justify-content: center;
    padding: 10px 15px; border-radius: 9px; text-decoration: none; font-weight: 700; font-size: 13px;
    border: 1px solid rgba(255,255,255,.35); color: white; background: rgba(255,255,255,.1);
}
.btn-top:hover { background: rgba(255,255,255,.2); color: white; }
.btn-top.primary { background: var(--orange); border-color: var(--orange); color: #32144a; }
.btn-top.primary:hover { background: #ffc36d; color: #32144a; }
.content { padding: 26px 30px 30px; }
.summary-grid {
    display: grid; grid-template-columns: repeat(3, minmax(0,1fr));
    gap: 15px; margin-bottom: 23px;
}
.summary-card {
    border: 1px solid #eee7f4; background: #fcfaff; border-radius: 13px;
    padding: 17px 19px; display: flex; align-items: center; gap: 14px;
}
.summary-icon {
    width: 44px; height: 44px; border-radius: 12px; display: grid; place-items: center;
    background: #f0e5f8; color: var(--purple); font-size: 18px;
}
.summary-label { color: #81778b; font-size: 12px; margin-bottom: 4px; }
.summary-value { font-size: 23px; font-weight: 800; color: var(--purple-dark); line-height: 1.1; }
.toolbar {
    display: flex; align-items: center; justify-content: space-between;
    gap: 12px; flex-wrap: wrap; margin-bottom: 17px;
}
.search-box { position: relative; flex: 1; min-width: 220px; max-width: 450px; }
.search-box i { position: absolute; top: 50%; left: 14px; transform: translateY(-50%); color: #86659b; }
.search-box input { padding-left: 40px; }
.toolbar .form-control, .toolbar .form-select {
    min-height: 42px; border-radius: 9px; border-color: #ddd4e6; font-size: 13px;
}
.toolbar .form-control:focus, .toolbar .form-select:focus {
    border-color: var(--purple-light); box-shadow: 0 0 0 3px rgba(112,38,160,.1);
}
.toolbar-right { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
.btn-refresh {
    min-height: 42px; padding: 0 14px; border-radius: 9px; border: 1px solid #d9c8e5;
    background: #f5effa; color: var(--purple); font-weight: 700; font-size: 13px;
}
.btn-refresh:hover { background: #eadcf5; }
.table-shell { border: 1px solid #ece5f1; border-radius: 12px; overflow: hidden; }
.table-responsive { margin: 0; }
table { margin: 0 !important; min-width: 1050px; }
thead th {
    background: #2b2037 !important; color: white !important; padding: 15px 13px !important;
    font-size: 12px; font-weight: 700; white-space: nowrap; border-color: #4a3c55 !important;
}
tbody td { padding: 14px 13px !important; font-size: 13px; vertical-align: middle; border-color: #f0ebf4; }
tbody tr:hover { background: #fbf8fe; }
.job-number { color: var(--purple); font-weight: 800; }
.status-badge {
    display: inline-block; padding: 6px 10px; border-radius: 30px;
    font-size: 11px; font-weight: 800; white-space: nowrap;
}
.status-pending { color: #875900; background: #fff1ce; }
.status-assigned { color: #1555a1; background: #e2efff; }
.status-progress { color: #5b3290; background: #eee3fb; }
.status-completed { color: #187347; background: #dff6e9; }
.status-other { color: #5b5362; background: #eeeaf1; }
.action-btn {
    border: 1px solid #e2d5ec; background: #f8f2fc; color: var(--purple);
    border-radius: 7px; padding: 7px 10px; font-size: 12px; font-weight: 700;
}
.action-btn:hover { background: #eadcf5; }
.state-row { text-align: center; padding: 34px 16px !important; color: #81778b; }
.state-row i { font-size: 24px; margin-bottom: 9px; display: block; }
#errorDetails { display: none; white-space: pre-wrap; overflow-wrap: anywhere; font-size: 12px; }
.table-footer {
    display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap;
    gap: 10px; padding: 14px 3px 0; color: #81778b; font-size: 12px;
}
.footer-note { padding: 14px; text-align: center; background: #faf9fc; border-top: 1px solid #eee8f2; color: #8c8393; font-size: 11px; }
.modal-content { border: 0; border-radius: 15px; overflow: hidden; }
.modal-header { color: white; background: linear-gradient(120deg, var(--purple-dark), var(--purple-light)); }
.detail-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
.detail-item { padding: 12px; background: #faf7fd; border: 1px solid #eee7f4; border-radius: 9px; }
.detail-label { color: #877b91; font-size: 11px; margin-bottom: 5px; }
.detail-value { color: #342142; font-size: 13px; font-weight: 700; overflow-wrap: anywhere; }
@media (max-width: 768px) {
    .page-wrap { width: 96%; margin-top: 15px; }
    .page-header, .content { padding: 20px 16px; }
    .page-header h1 { font-size: 21px; }
    .summary-grid { grid-template-columns: 1fr; }
    .toolbar-right { width: 100%; }
    .toolbar-right .form-select { flex: 1; }
    .detail-grid { grid-template-columns: 1fr; }
}
</style>
</head>
<body>
<div class="page-wrap">
  <section class="page-card">
    <header class="page-header">
      <div class="heading-wrap">
        <div class="header-icon"><i class="fa-solid fa-list-check"></i></div>
        <div>
          <h1>Job Order Management</h1>
          <p>View and manage all production job orders</p>
        </div>
      </div>
      <div class="header-actions">
        <a class="btn-top" href="javascript:history.back()"><i class="fa-solid fa-arrow-left"></i> Back</a>
        <a class="btn-top primary" href="AddJobOrder.jsp"><i class="fa-solid fa-plus"></i> Create Job Order</a>
      </div>
    </header>

    <main class="content">
      <div class="summary-grid">
        <div class="summary-card">
          <div class="summary-icon"><i class="fa-solid fa-clipboard-list"></i></div>
          <div><div class="summary-label">Total Job Orders</div><div class="summary-value" id="totalCount">—</div></div>
        </div>
        <div class="summary-card">
          <div class="summary-icon"><i class="fa-solid fa-hourglass-half"></i></div>
          <div><div class="summary-label">Pending / Assigned</div><div class="summary-value" id="pendingCount">—</div></div>
        </div>
        <div class="summary-card">
          <div class="summary-icon"><i class="fa-solid fa-circle-check"></i></div>
          <div><div class="summary-label">Completed Jobs</div><div class="summary-value" id="completedCount">—</div></div>
        </div>
      </div>

      <div id="notice" class="alert alert-info d-none" role="alert"></div>

      <div class="toolbar">
        <div class="search-box">
          <i class="fa-solid fa-magnifying-glass"></i>
          <input type="search" id="searchInput" class="form-control" placeholder="Search job ID, name, customer, machine...">
        </div>
        <div class="toolbar-right">
          <select id="statusFilter" class="form-select" aria-label="Filter by status" style="min-width:170px">
            <option value="">All statuses</option>
            <option value="pending">Pending</option>
            <option value="assigned">Assigned</option>
            <option value="in progress">In Progress</option>
            <option value="completed">Completed</option>
          </select>
          <button type="button" class="btn-refresh" id="refreshBtn"><i class="fa-solid fa-rotate me-1"></i> Refresh</button>
        </div>
      </div>

      <div class="table-shell">
        <div class="table-responsive">
          <table class="table table-hover align-middle">
            <thead>
              <tr>
                <th>Job ID</th>
                <th>Customer ID</th>
                <th>Machine ID</th>
                <th>Worker ID</th>
                <th>Job Name</th>
                <th>Quantity</th>
                <th>Design File</th>
                <th>Order Date</th>
                <th>Status</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody id="jobTableBody">
              <tr><td colspan="10" class="state-row"><i class="fa-solid fa-spinner fa-spin"></i>Loading job orders...</td></tr>
            </tbody>
          </table>
        </div>
      </div>
      <div class="table-footer">
        <span id="resultCount">Loading records...</span>
        <span>Smart Tool Room &amp; Production Management System</span>
      </div>
      <div id="errorDetails" class="alert alert-danger mt-3"></div>
    </main>
    <footer class="footer-note">Smart Tool Room &amp; Production Management System</footer>
  </section>
</div>

<div class="modal fade" id="jobDetailsModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title"><i class="fa-solid fa-circle-info me-2"></i>Job Order Details</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body"><div class="detail-grid" id="jobDetailsContent"></div></div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button></div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
"use strict";

/* If your backend uses another port, change this URL to match it. */
const JOB_LIST_API = "http://localhost:8082/joborder/view";
let allJobs = [];

function getValue(object, names) {
    for (let i = 0; i < names.length; i++) {
        if (object && object[names[i]] !== undefined && object[names[i]] !== null) {
            return object[names[i]];
        }
    }
    return "";
}

function displayValue(value) {
    return value === null || value === undefined || value === "" ? "—" : String(value);
}

function formatDate(value) {
    if (!value) return "—";
    const text = String(value);
    if (/^\d{4}-\d{2}-\d{2}/.test(text)) {
        const parts = text.substring(0, 10).split("-");
        return parts[2] + "-" + parts[1] + "-" + parts[0];
    }
    return text;
}

function getStatusClass(status) {
    const normalized = String(status || "").toLowerCase();
    if (normalized.includes("pending")) return "status-pending";
    if (normalized.includes("assigned")) return "status-assigned";
    if (normalized.includes("progress") || normalized.includes("started")) return "status-progress";
    if (normalized.includes("completed") || normalized.includes("delivered")) return "status-completed";
    return "status-other";
}

function makeCell(text, className) {
    const td = document.createElement("td");
    td.textContent = displayValue(text);
    if (className) td.className = className;
    return td;
}

function showNotice(message, type) {
    const notice = document.getElementById("notice");
    notice.className = "alert alert-" + (type || "info");
    notice.textContent = message;
}

function hideNotice() {
    const notice = document.getElementById("notice");
    notice.className = "alert alert-info d-none";
    notice.textContent = "";
}

function renderJobs() {
    const tbody = document.getElementById("jobTableBody");
    const search = document.getElementById("searchInput").value.trim().toLowerCase();
    const statusFilter = document.getElementById("statusFilter").value.toLowerCase();

    const filtered = allJobs.filter(function(job) {
        const jobId = getValue(job, ["job_id", "jobId"]);
        const customerId = getValue(job, ["customer_id", "customerId"]);
        const machineId = getValue(job, ["machine_id", "machineId"]);
        const workerId = getValue(job, ["worker_id", "workerId"]);
        const name = getValue(job, ["job_name", "jobName"]);
        const status = getValue(job, ["status"]);
        const searchable = [jobId, customerId, machineId, workerId, name,
            getValue(job, ["design_file", "designFile"]), status].join(" ").toLowerCase();

        return searchable.includes(search) &&
            (!statusFilter || String(status).toLowerCase() === statusFilter);
    });

    tbody.innerHTML = "";

    if (filtered.length === 0) {
        const tr = document.createElement("tr");
        const td = document.createElement("td");
        td.colSpan = 10;
        td.className = "state-row";
        td.innerHTML = '<i class="fa-regular fa-folder-open"></i>No job orders match your search.';
        tr.appendChild(td);
        tbody.appendChild(tr);
    } else {
        filtered.forEach(function(job) {
            const tr = document.createElement("tr");
            const jobId = getValue(job, ["job_id", "jobId"]);
            tr.appendChild(makeCell("JOB-" + displayValue(jobId), "job-number"));
            tr.appendChild(makeCell(getValue(job, ["customer_id", "customerId"])));
            tr.appendChild(makeCell(getValue(job, ["machine_id", "machineId"])));
            tr.appendChild(makeCell(getValue(job, ["worker_id", "workerId"])));
            tr.appendChild(makeCell(getValue(job, ["job_name", "jobName"])));
            tr.appendChild(makeCell(getValue(job, ["quantity"])));
            tr.appendChild(makeCell(getValue(job, ["design_file", "designFile"])));
            tr.appendChild(makeCell(formatDate(getValue(job, ["order_date", "orderDate"]))));

            const statusTd = document.createElement("td");
            const badge = document.createElement("span");
            const status = getValue(job, ["status"]);
            badge.className = "status-badge " + getStatusClass(status);
            badge.textContent = displayValue(status);
            statusTd.appendChild(badge);
            tr.appendChild(statusTd);

            const actionTd = document.createElement("td");
            const actionBtn = document.createElement("button");
            actionBtn.type = "button";
            actionBtn.className = "action-btn";
            actionBtn.innerHTML = '<i class="fa-regular fa-eye me-1"></i> Details';
            actionBtn.addEventListener("click", function() { showJobDetails(job); });
            actionTd.appendChild(actionBtn);
            tr.appendChild(actionTd);
            tbody.appendChild(tr);
        });
    }

    document.getElementById("resultCount").textContent =
        "Showing " + filtered.length + " of " + allJobs.length + " job orders";
}

function updateSummary() {
    document.getElementById("totalCount").textContent = allJobs.length;
    let pending = 0;
    let completed = 0;
    allJobs.forEach(function(job) {
        const status = String(getValue(job, ["status"])).toLowerCase();
        if (status.includes("pending") || status.includes("assigned")) pending++;
        if (status.includes("completed") || status.includes("delivered")) completed++;
    });
    document.getElementById("pendingCount").textContent = pending;
    document.getElementById("completedCount").textContent = completed;
}

function showJobDetails(job) {
    const details = [
        ["Job ID", getValue(job, ["job_id", "jobId"])],
        ["Customer ID", getValue(job, ["customer_id", "customerId"])],
        ["Machine ID", getValue(job, ["machine_id", "machineId"])],
        ["Worker ID", getValue(job, ["worker_id", "workerId"])],
        ["Job Name", getValue(job, ["job_name", "jobName"])],
        ["Quantity", getValue(job, ["quantity"])],
        ["Design File", getValue(job, ["design_file", "designFile"])],
        ["Order Date", formatDate(getValue(job, ["order_date", "orderDate"]))],
        ["Start Date", formatDate(getValue(job, ["start_date", "startDate"]))],
        ["Complete Date", formatDate(getValue(job, ["complete_date", "completeDate"]))],
        ["Status", getValue(job, ["status"])]
    ];

    const container = document.getElementById("jobDetailsContent");
    container.innerHTML = "";
    details.forEach(function(item) {
        const box = document.createElement("div");
        box.className = "detail-item";
        const label = document.createElement("div");
        label.className = "detail-label";
        label.textContent = item[0];
        const value = document.createElement("div");
        value.className = "detail-value";
        value.textContent = displayValue(item[1]);
        box.appendChild(label);
        box.appendChild(value);
        container.appendChild(box);
    });

    bootstrap.Modal.getOrCreateInstance(document.getElementById("jobDetailsModal")).show();
}

async function loadJobOrders() {
    const tbody = document.getElementById("jobTableBody");
    const errorDetails = document.getElementById("errorDetails");
    errorDetails.style.display = "none";
    errorDetails.textContent = "";
    hideNotice();
    tbody.innerHTML = '<tr><td colspan="10" class="state-row"><i class="fa-solid fa-spinner fa-spin"></i>Loading job orders...</td></tr>';
    document.getElementById("refreshBtn").disabled = true;

    try {
        const response = await fetch(JOB_LIST_API, {
            method: "GET",
            headers: { "Accept": "application/json" }
        });

        if (!response.ok) {
            const body = await response.text();
            throw new Error("HTTP " + response.status + " from " + JOB_LIST_API +
                (body ? "\nServer response: " + body.substring(0, 500) : ""));
        }

        const data = await response.json();
        if (!Array.isArray(data)) {
            throw new Error("The API response is not a JSON array. Check GET " + JOB_LIST_API);
        }

        allJobs = data;
        updateSummary();
        renderJobs();

        if (allJobs.length === 0) {
            showNotice("API connection is working, but the backend returned zero job orders.", "warning");
        } else {
            showNotice("Loaded " + allJobs.length + " job order(s) successfully.", "success");
        }
    } catch (error) {
        console.error("Unable to load job orders:", error);
        allJobs = [];
        updateSummary();
        document.getElementById("resultCount").textContent = "Could not load job orders";
        tbody.innerHTML = '<tr><td colspan="10" class="state-row"><i class="fa-solid fa-triangle-exclamation"></i>Unable to load job orders from the backend.</td></tr>';
        errorDetails.style.display = "block";
        errorDetails.textContent =
            "Error: " + error.message +
            "\n\nCheck these items:\n" +
            "1. Backend is running on port 8082.\n" +
            "2. Open " + JOB_LIST_API + " directly in a browser.\n" +
            "3. Backend has GET /joborder/view mapped to the job_order table.\n" +
            "4. CORS allows http://localhost:8080.";
    } finally {
        document.getElementById("refreshBtn").disabled = false;
    }
}

document.addEventListener("DOMContentLoaded", function() {
    document.getElementById("searchInput").addEventListener("input", renderJobs);
    document.getElementById("statusFilter").addEventListener("change", renderJobs);
    document.getElementById("refreshBtn").addEventListener("click", loadJobOrders);
    loadJobOrders();
});
</script>
</body>
</html>
