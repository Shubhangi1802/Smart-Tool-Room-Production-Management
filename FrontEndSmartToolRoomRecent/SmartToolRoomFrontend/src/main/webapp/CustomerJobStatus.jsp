<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Job Status | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
      rel="stylesheet">

<style>

body {
    margin: 0;
    background: #f7f6fc;
    color: #24213b;
    font-family: "Segoe UI", Arial, sans-serif;
}

.sidebar {
    position: fixed;
    left: 0;
    top: 0;
    bottom: 0;
    width: 240px;
    background: linear-gradient(180deg, #4e18a0, #7029d5 65%, #812ee2);
    color: white;
    padding: 24px 15px;
}

.brand {
    text-align: center;
    padding-bottom: 25px;
    border-bottom: 1px solid rgba(255,255,255,.2);
    margin-bottom: 22px;
}

.brand-icon {
    width: 55px;
    height: 55px;
    margin: auto;
    margin-bottom: 10px;
    border-radius: 17px;
    display: grid;
    place-items: center;
    background: rgba(255,255,255,.16);
}

.nav-menu {
    list-style: none;
    padding: 0;
}

.nav-menu li {
    margin-bottom: 8px;
}

.nav-menu a {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 13px;
    border-radius: 11px;
    color: #f4edff;
    text-decoration: none;
    font-size: 13px;
}

.nav-menu a:hover {
    background: rgba(255,255,255,.14);
    color: white;
}

.nav-menu a.active {
    background: white;
    color: #4c159b;
    font-weight: bold;
}

.logout-link {
    position: absolute;
    bottom: 25px;
    left: 15px;
    right: 15px;
    display: flex;
    gap: 13px;
    padding: 13px;
    border-radius: 11px;
    color: white;
    text-decoration: none;
    background: rgba(255,255,255,.1);
}

.logout-link:hover {
    background: #e9435e;
}

.main {
    margin-left: 240px;
    min-height: 100vh;
}

.topbar {
    height: 76px;
    background: white;
    border-bottom: 1px solid #efedf5;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 30px;
}

.topbar-left {
    display: flex;
    align-items: center;
    gap: 15px;
}

.top-icon {
    width: 42px;
    height: 42px;
    display: grid;
    place-items: center;
    color: #6525c5;
    background: #f2eaff;
    border-radius: 13px;
}

.topbar h4 {
    margin: 0;
    font-size: 19px;
}

.breadcrumb-text {
    font-size: 11px;
    color: #85839a;
}

.user-area {
    display: flex;
    align-items: center;
    gap: 12px;
}

.user-avatar {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    background: linear-gradient(135deg, #6e2bd3, #9b58ed);
    color: white;
    display: grid;
    place-items: center;
}

.user-text strong {
    display: block;
    font-size: 12px;
}

.user-text small {
    color: #85839a;
    font-size: 10px;
}

.page-content {
    padding: 26px 30px;
}

.hero {
    padding: 25px 28px;
    margin-bottom: 22px;
    border-radius: 17px;
    background: linear-gradient(110deg, #f0e7ff, #e9ddff 60%, #a878f4);
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.hero-content {
    display: flex;
    align-items: center;
    gap: 18px;
}

.hero-icon {
    width: 68px;
    height: 68px;
    border-radius: 50%;
    display: grid;
    place-items: center;
    color: white;
    background: linear-gradient(135deg, #5b20bd, #812ee1);
}

.hero h1 {
    color: #371078;
    font-size: 26px;
    margin: 0;
}

.hero p {
    color: #64577e;
    margin: 5px 0 0;
}

.summary-card {
    background: white;
    padding: 17px;
    border-radius: 14px;
    box-shadow: 0 5px 17px rgba(35,20,70,.05);
    display: flex;
    align-items: center;
    gap: 13px;
}

.summary-icon {
    width: 48px;
    height: 48px;
    border-radius: 14px;
    display: grid;
    place-items: center;
}

.purple {
    background: #f0e5ff;
    color: #7124cf;
}

.blue {
    background: #e2f0ff;
    color: #1976d2;
}

.green {
    background: #e1f8ec;
    color: #15964d;
}

.orange {
    background: #fff0df;
    color: #e87512;
}

.summary-number {
    font-size: 23px;
    font-weight: bold;
}

.summary-label {
    color: #77758a;
    font-size: 12px;
}

.status-card {
    margin-top: 22px;
    background: white;
    border-radius: 14px;
    padding: 20px;
    box-shadow: 0 5px 17px rgba(35,20,70,.05);
}

.status-table {
    width: 100%;
    min-width: 950px;
}

.status-table th {
    background: linear-gradient(100deg, #6020bd, #7626d2);
    color: white;
    padding: 13px;
    font-size: 11px;
}

.status-table td {
    padding: 13px;
    border-bottom: 1px solid #eee;
    font-size: 11px;
}

.job-id {
    color: #5920b5;
    font-weight: bold;
}

.status-badge {
    padding: 6px 10px;
    border-radius: 7px;
    font-size: 10px;
    font-weight: bold;
}

.pending {
    background: #fff0d9;
    color: #d66a08;
}

.in-progress {
    background: #e4f1ff;
    color: #1266bd;
}

.completed {
    background: #dcf7e8;
    color: #16834a;
}

.progress {
    height: 8px;
    min-width: 100px;
}

</style>

</head>

<body>

<!-- SIDEBAR -->

<aside class="sidebar">

    <div class="brand">

        <div class="brand-icon">
            <i class="fa-solid fa-user"></i>
        </div>

        <h5>Customer Portal</h5>
        <small>SMART TOOL ROOM</small>

    </div>

    <ul class="nav-menu">

        <li>
            <a href="CustomerDashboard.jsp">
                <i class="fa-solid fa-house"></i>
                Dashboard
            </a>
        </li>

        <li>
            <a href="CustomerOrder.jsp">
                <i class="fa-solid fa-box"></i>
                My Orders
            </a>
        </li>

        <li>
            <a href="CustomerJobStatus.jsp" class="active">
                <i class="fa-solid fa-chart-line"></i>
                Job Status
            </a>
        </li>

        <li>
            <a href="CustomerInvoice.jsp">
                <i class="fa-solid fa-file-invoice"></i>
                My Invoices
            </a>
        </li>

        <li>
            <a href="CustomerPayment.jsp">
                <i class="fa-solid fa-credit-card"></i>
                Payments
            </a>
        </li>

        <li>
            <a href="CustomerProfile.jsp">
                <i class="fa-solid fa-circle-user"></i>
                My Profile
            </a>
        </li>

    </ul>

    <a href="CustomerLogin.jsp"
       class="logout-link"
       id="logoutLink">

        <i class="fa-solid fa-right-from-bracket"></i>
        Logout

    </a>

</aside>


<!-- MAIN -->

<main class="main">

    <header class="topbar">

        <div class="topbar-left">

            <div class="top-icon">
                <i class="fa-solid fa-chart-line"></i>
            </div>

            <div>

                <h4>Job Status</h4>

                <div class="breadcrumb-text">
                    Home › Job Status
                </div>

            </div>

        </div>


        <div class="user-area">

            <div class="user-avatar">
                <i class="fa-solid fa-user"></i>
            </div>

            <div class="user-text">

                <strong id="headerCustomerName">
                    Loading...
                </strong>

                <small>
                    Customer Account
                </small>

            </div>

        </div>

    </header>


    <section class="page-content">

        <div class="hero">

            <div class="hero-content">

                <div class="hero-icon">
                    <i class="fa-solid fa-chart-line"></i>
                </div>

                <div>

                    <h1>Job Status</h1>

                    <p>
                        Track your production job progress
                    </p>

                </div>

            </div>

        </div>


        <!-- SUMMARY -->

        <div class="row g-3">

            <div class="col-md-3">

                <div class="summary-card">

                    <div class="summary-icon purple">
                        <i class="fa-solid fa-cube"></i>
                    </div>

                    <div>

                        <div class="summary-number"
                             id="totalJobs">
                            0
                        </div>

                        <div class="summary-label">
                            Total Jobs
                        </div>

                    </div>

                </div>

            </div>


            <div class="col-md-3">

                <div class="summary-card">

                    <div class="summary-icon orange">
                        <i class="fa-solid fa-clock"></i>
                    </div>

                    <div>

                        <div class="summary-number"
                             id="pendingJobs">
                            0
                        </div>

                        <div class="summary-label">
                            Pending
                        </div>

                    </div>

                </div>

            </div>


            <div class="col-md-3">

                <div class="summary-card">

                    <div class="summary-icon blue">
                        <i class="fa-solid fa-gears"></i>
                    </div>

                    <div>

                        <div class="summary-number"
                             id="activeJobs">
                            0
                        </div>

                        <div class="summary-label">
                            In Progress
                        </div>

                    </div>

                </div>

            </div>


            <div class="col-md-3">

                <div class="summary-card">

                    <div class="summary-icon green">
                        <i class="fa-solid fa-circle-check"></i>
                    </div>

                    <div>

                        <div class="summary-number"
                             id="completedJobs">
                            0
                        </div>

                        <div class="summary-label">
                            Completed
                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- TABLE -->

        <div class="status-card">

            <div class="d-flex justify-content-between mb-3">

                <div>

                    <h5>
                        Production Job Status
                    </h5>

                    <small class="text-muted">
                        Track your submitted jobs
                    </small>

                </div>

                <button type="button"
                        class="btn btn-sm btn-light"
                        id="refreshBtn">

                    <i class="fa-solid fa-rotate-right"></i>
                    Refresh

                </button>

            </div>


            <div class="table-responsive">

                <table class="table status-table">

                    <thead>

                        <tr>

                            <th>Job ID</th>
                            <th>Job Name</th>
                            <th>Quantity</th>
                            <th>Machine ID</th>
                            <th>Worker ID</th>
                            <th>Order Date</th>
                            <th>Start Date</th>
                            <th>Complete Date</th>
                            <th>Status</th>
                            <th>Progress</th>

                        </tr>

                    </thead>

                    <tbody id="statusTableBody">

                        <tr>

                            <td colspan="10"
                                class="text-center">

                                Loading job status...

                            </td>

                        </tr>

                    </tbody>

                </table>

            </div>

        </div>

    </section>

</main>


<script>

"use strict";

/*
 * CustomerOrder.jsp is using backend port 8082.
 * Therefore same backend URL is used here.
 */
var API_BASE_URL = "http://localhost:8082";

var currentCustomer = null;
var allJobs = [];


function getElement(id) {
    return document.getElementById(id);
}


async function apiGet(url) {

    var response = await fetch(url, {
        method: "GET",
        headers: {
            "Accept": "application/json"
        }
    });

    if (!response.ok) {

        throw new Error(
            "API failed. HTTP " + response.status
        );

    }

    return response.json();
}


function normalizeStatus(status) {

    return String(status || "")
        .trim()
        .toLowerCase();

}


function getStatusClass(status) {

    var value = normalizeStatus(status);

    if (value === "pending") {
        return "pending";
    }

    if (value === "in progress" ||
        value === "in_progress") {

        return "in-progress";
    }

    if (value === "completed") {
        return "completed";
    }

    return "pending";
}


function getProgress(status) {

    var value = normalizeStatus(status)
        .replace(/_/g, " ")
        .toUpperCase();

    if (value === "PENDING") {
        return 0;
    }

    if (value === "ASSIGNED") {
        return 10;
    }

    if (value === "IN PROGRESS") {
        return 50;
    }

    if (value === "COMPLETED") {
        return 100;
    }

    return 0;
}


function formatDate(value) {

    if (!value) {
        return "—";
    }

    return String(value).substring(0, 10);

}


function updateSummary() {

    var pending = 0;
    var active = 0;
    var completed = 0;

    for (var i = 0; i < allJobs.length; i++) {

        var status =
            normalizeStatus(allJobs[i].status);

        if (status === "pending") {

            pending++;

        } else if (
            status === "in progress" ||
            status === "in_progress"
        ) {

            active++;

        } else if (status === "completed") {

            completed++;

        }

    }

    getElement("totalJobs").textContent =
        allJobs.length;

    getElement("pendingJobs").textContent =
        pending;

    getElement("activeJobs").textContent =
        active;

    getElement("completedJobs").textContent =
        completed;

}


function createCell(value, className) {

    var td = document.createElement("td");

    if (value === null ||
        value === undefined ||
        value === "") {

        td.textContent = "—";

    } else {

        td.textContent = value;

    }

    if (className) {
        td.className = className;
    }

    return td;
}


function renderJobs() {

    var tbody =
        getElement("statusTableBody");

    tbody.innerHTML = "";


    if (allJobs.length === 0) {

        var emptyRow =
            document.createElement("tr");

        var emptyCell =
            document.createElement("td");

        emptyCell.colSpan = 10;
        emptyCell.className = "text-center";
        emptyCell.textContent =
            "No jobs found.";

        emptyRow.appendChild(emptyCell);
        tbody.appendChild(emptyRow);

        return;
    }


    for (var i = 0;
         i < allJobs.length;
         i++) {

        var job = allJobs[i];

        var row =
            document.createElement("tr");


        row.appendChild(
            createCell(
                "JOB" + job.job_id,
                "job-id"
            )
        );


        row.appendChild(
            createCell(job.job_name)
        );


        row.appendChild(
            createCell(job.quantity)
        );


        row.appendChild(
            createCell(job.machine_id)
        );


        row.appendChild(
            createCell(job.worker_id)
        );


        row.appendChild(
            createCell(
                formatDate(job.order_date)
            )
        );


        row.appendChild(
            createCell(
                formatDate(job.start_date)
            )
        );


        row.appendChild(
            createCell(
                formatDate(job.complete_date)
            )
        );


        /* STATUS */

        var statusCell =
            document.createElement("td");

        var badge =
            document.createElement("span");

        badge.className =
            "status-badge " +
            getStatusClass(job.status);

        badge.textContent =
            job.status || "UNKNOWN";

        statusCell.appendChild(badge);

        row.appendChild(statusCell);


        /* PROGRESS */

        var progressCell =
            document.createElement("td");

        var progressValue =
            getProgress(job.status);

        progressCell.innerHTML =
            '<div class="progress">' +
            '<div class="progress-bar" ' +
            'style="width:' +
            progressValue +
            '%"></div>' +
            '</div>' +
            '<small>' +
            progressValue +
            '%</small>';

        row.appendChild(progressCell);


        tbody.appendChild(row);

    }

}


async function loadJobs() {

    if (!currentCustomer ||
        !currentCustomer.customer_id) {

        throw new Error(
            "Customer ID is not available."
        );

    }


    var customerId =
        currentCustomer.customer_id;


    var result =
        await apiGet(
            API_BASE_URL +
            "/joborder/customer/" +
            encodeURIComponent(customerId)
        );


    if (!Array.isArray(result)) {

        throw new Error(
            "Invalid job order response."
        );

    }


    allJobs = result;

    updateSummary();

    renderJobs();

}


async function loadCustomer() {

    var userId =
        sessionStorage.getItem(
            "customerUserId"
        );


    if (!userId) {

        alert(
            "Customer session not found. Please login again."
        );

        return;

    }


    try {

        currentCustomer =
            await apiGet(
                API_BASE_URL +
                "/customer/user/" +
                encodeURIComponent(userId)
            );


        if (!currentCustomer ||
            !currentCustomer.customer_id) {

            throw new Error(
                "Customer ID not found."
            );

        }


        getElement(
            "headerCustomerName"
        ).textContent =
            currentCustomer.name ||
            "Customer";


        await loadJobs();


    } catch (error) {

        console.error(
            "Job Status Error:",
            error
        );


        getElement(
            "statusTableBody"
        ).innerHTML =
            '<tr>' +
            '<td colspan="10" ' +
            'class="text-center text-danger">' +
            'Unable to load job status.' +
            '</td>' +
            '</tr>';

    }

}


document.addEventListener(
    "DOMContentLoaded",
    function () {

        getElement(
            "refreshBtn"
        ).addEventListener(
            "click",
            function () {

                loadCustomer();

            }
        );


        getElement(
            "logoutLink"
        ).addEventListener(
            "click",
            function () {

                sessionStorage.removeItem(
                    "customerUserId"
                );

                sessionStorage.removeItem(
                    "customerName"
                );

            }
        );


        loadCustomer();

    }
);

</script>

</body>
</html>