
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Job Order | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
    background:
        radial-gradient(circle at 5% 5%, rgba(168,85,247,.15), transparent 30%),
        radial-gradient(circle at 95% 95%, rgba(124,58,237,.15), transparent 32%),
        linear-gradient(135deg,#f8f6ff,#eeebff);
    color: #281542;
}

.main-container {
    width: 94%;
    max-width: 1050px;
    margin: 32px auto 45px;
}

.job-card {
    background: #fff;
    border: 1px solid #e8defa;
    border-radius: 24px;
    overflow: hidden;
    box-shadow: 0 22px 65px rgba(63,30,115,.15);
}

.job-header {
    position: relative;
    overflow: hidden;
    display: flex;
    align-items: center;
    gap: 20px;
    padding: 30px 35px;
    color: white;
    background: linear-gradient(120deg,#29104d,#5b21b6 60%,#9333ea);
}

.job-header::after {
    content: "";
    position: absolute;
    width: 220px;
    height: 220px;
    right: -65px;
    top: -125px;
    border: 1px solid rgba(255,255,255,.2);
    border-radius: 50%;
}

.header-icon {
    flex-shrink: 0;
    width: 68px;
    height: 68px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 20px;
    background: rgba(255,255,255,.15);
    border: 1px solid rgba(255,255,255,.25);
    color: #ffd166;
    font-size: 27px;
}

.header-text { position: relative; z-index: 1; }

.job-header h2 {
    margin: 0;
    font-size: 28px;
    font-weight: 800;
    letter-spacing: -.5px;
}

.job-header p {
    margin: 7px 0 0;
    color: #e9ddff;
    font-size: 13px;
}

.header-chip {
    display: inline-block;
    margin-top: 11px;
    padding: 5px 11px;
    border-radius: 20px;
    border: 1px solid rgba(255,255,255,.22);
    background: rgba(255,255,255,.1);
    color: #fff;
    font-size: 11px;
}

.job-body { padding: 30px; }

.form-section {
    padding: 24px;
    margin-bottom: 22px;
    background: linear-gradient(135deg,#fff,#fcfaff);
    border: 1px solid #e9e0f8;
    border-radius: 18px;
    transition: border-color .2s ease, box-shadow .2s ease;
}

.form-section:hover {
    border-color: #d8c5fb;
    box-shadow: 0 8px 24px rgba(91,33,182,.05);
}

.section-title {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 23px;
    padding-bottom: 14px;
    border-bottom: 1px solid #eee6f8;
    color: #45206e;
    font-size: 16px;
    font-weight: 800;
}

.section-title-icon {
    width: 38px;
    height: 38px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    border-radius: 12px;
    color: #7c3aed;
    background: #f0e7ff;
}

.section-subtitle {
    display: block;
    margin-top: 3px;
    color: #9a8bab;
    font-size: 11px;
    font-weight: 400;
}

.form-label {
    margin-bottom: 9px;
    color: #49345f;
    font-size: 12px;
    font-weight: 750;
}

.required { color: #ef4444; }

.input-group-custom { position: relative; }

.input-icon {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    z-index: 2;
    color: #8b5cf6;
    font-size: 14px;
    pointer-events: none;
}

.input-group-custom .form-control,
.input-group-custom .form-select {
    padding-left: 43px;
}

.form-control,
.form-select {
    width: 100%;
    min-height: 48px;
    border: 1px solid #dfd4f2;
    border-radius: 12px;
    background-color: #fff;
    color: #352148;
    font-size: 13px;
    box-shadow: none;
    transition: border-color .2s ease, box-shadow .2s ease;
}

.form-control::placeholder { color: #aa9dbb; }

.form-control:hover,
.form-select:hover { border-color: #bda5ee; }

.form-control:focus,
.form-select:focus {
    border-color: #8b5cf6;
    box-shadow: 0 0 0 4px rgba(139,92,246,.12);
}

input[type="file"] {
    padding-top: 11px;
    padding-left: 43px;
    cursor: pointer;
    font-size: 12px;
}

.status-info {
    margin-top: 7px;
    color: #9484a8;
    font-size: 11px;
    line-height: 1.5;
}

.status-info i { color: #8b5cf6; }

.button-area { margin-top: 26px; }

.button-row {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
    gap: 13px;
}

.btn-create,
.btn-view-jobs,
.btn-back {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    border: 0;
    border-radius: 12px;
    text-decoration: none;
    font-size: 13px;
    font-weight: 750;
    transition: .2s ease;
    cursor: pointer;
}

.btn-create {
    min-width: 220px;
    min-height: 49px;
    padding: 12px 22px;
    color: #fff;
    background: linear-gradient(120deg,#6d28d9,#9333ea);
    box-shadow: 0 8px 20px rgba(124,58,237,.22);
}

.btn-create:hover {
    color: #fff;
    background: linear-gradient(120deg,#5b21b6,#7e22ce);
    transform: translateY(-2px);
    box-shadow: 0 12px 25px rgba(124,58,237,.28);
}

.btn-create:disabled {
    opacity: .65;
    cursor: not-allowed;
    transform: none;
}

.btn-view-jobs {
    min-height: 49px;
    padding: 12px 22px;
    color: #6428b4;
    background: #f2eaff;
    border: 1px solid #e3d3ff;
}

.btn-view-jobs:hover {
    color: #4c1d95;
    background: #e8dcff;
    transform: translateY(-2px);
}

.btn-back {
    min-height: 44px;
    margin-top: 15px;
    padding: 10px 23px;
    color: #6d28d9;
    background: #f4effb;
}

.btn-back:hover {
    color: #4c1d95;
    background: #e9ddff;
    transform: translateY(-2px);
}

#messageBox {
    display: none;
    margin-top: 18px;
    padding: 13px 16px;
    border-radius: 12px;
    font-size: 13px;
    text-align: center;
    white-space: pre-wrap;
}

.success-message {
    display: block !important;
    background: #e8f7ee;
    color: #157347;
    border: 1px solid #b7e4c7;
}

.error-message {
    display: block !important;
    background: #fdecec;
    color: #b02a37;
    border: 1px solid #f5c2c7;
}

.info-message {
    display: block !important;
    background: #eaf3ff;
    color: #164c87;
    border: 1px solid #c5dcfa;
}

.job-footer {
    padding: 16px;
    text-align: center;
    background: #faf8ff;
    border-top: 1px solid #eee6f8;
    color: #8e80a1;
    font-size: 11px;
}

@media (max-width: 768px) {
    .main-container { width: 96%; margin: 18px auto; }
    .job-header { padding: 24px 20px; gap: 14px; }
    .header-icon { width: 54px; height: 54px; font-size: 22px; }
    .job-header h2 { font-size: 23px; }
    .job-body { padding: 17px; }
    .form-section { padding: 17px; }
    .button-row { flex-direction: column; }
    .btn-create, .btn-view-jobs { width: 100%; }
}
</style>
</head>

<body>
<div class="main-container">
    <main class="job-card">

        <header class="job-header">
            <div class="header-icon">
                <i class="fa-solid fa-gears"></i>
            </div>
            <div class="header-text">
                <h2>Create Job Order</h2>
                <p>Manage customer orders and production assignments.</p>
                <span class="header-chip">
                    <i class="fa-solid fa-industry me-1"></i>
                    Smart Tool Room Management
                </span>
            </div>
        </header>

        <div class="job-body">
            <form id="jobOrderForm" onsubmit="return false;">

                <section class="form-section">
                    <div class="section-title">
                        <div class="section-title-icon">
                            <i class="fa-solid fa-file-circle-plus"></i>
                        </div>
                        <div>
                            Order Details
                            <span class="section-subtitle">Enter the customer and order information</span>
                        </div>
                    </div>

                    <div class="row g-4">
                        <div class="col-md-6">
                            <label for="customer_id" class="form-label">
                                Customer <span class="required">*</span>
                            </label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-user input-icon"></i>
                                <select id="customer_id" class="form-select" required>
                                    <option value="">Loading customers...</option>
                                </select>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label for="job_name" class="form-label">
                                Job Name <span class="required">*</span>
                            </label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-briefcase input-icon"></i>
                                <input type="text" id="job_name" class="form-control"
                                       placeholder="Enter job name" maxlength="100" required>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label for="quantity" class="form-label">
                                Quantity <span class="required">*</span>
                            </label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-layer-group input-icon"></i>
                                <input type="number" id="quantity" class="form-control"
                                       placeholder="Enter quantity" min="1" step="1" required>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label for="order_date" class="form-label">
                                Order Date <span class="required">*</span>
                            </label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-calendar-days input-icon"></i>
                                <input type="date" id="order_date" class="form-control" required>
                            </div>
                        </div>
                    </div>
                </section>

                <section class="form-section">
                    <div class="section-title">
                        <div class="section-title-icon">
                            <i class="fa-solid fa-industry"></i>
                        </div>
                        <div>
                            Production Assignment
                            <span class="section-subtitle">Choose the machine, worker and current status</span>
                        </div>
                    </div>

                    <div class="row g-4">
                        <div class="col-md-6">
                            <label for="machine_id" class="form-label">
                                Machine <span class="required">*</span>
                            </label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-gears input-icon"></i>
                                <select id="machine_id" class="form-select" required>
                                    <option value="">Loading machines...</option>
                                </select>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label for="worker_id" class="form-label">
                                Worker <span class="required">*</span>
                            </label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-user-gear input-icon"></i>
                                <select id="worker_id" class="form-select" required>
                                    <option value="">Loading workers...</option>
                                </select>
                            </div>
                            <div class="status-info">
                                <i class="fa-solid fa-circle-info me-1"></i>
                                Select a worker from the available records.
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label for="design_file" class="form-label">Upload Design</label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-file-arrow-up input-icon"></i>
                                <input type="file" id="design_file" class="form-control"
                                       accept=".jpg,.jpeg,.png,.pdf,.dwg">
                            </div>
                            <div class="status-info">
                                <i class="fa-solid fa-circle-info me-1"></i>
                                Select a design file if required.
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label for="status" class="form-label">
                                Job Status <span class="required">*</span>
                            </label>
                            <div class="input-group-custom">
                                <i class="fa-solid fa-chart-simple input-icon"></i>
                                <select id="status" class="form-select" required>
                                    <option value="Pending" selected>Pending</option>
                                    <option value="Assigned">Assigned</option>
                                    <option value="In Progress">In Progress</option>
                                    <option value="Completed">Completed</option>
                                </select>
                            </div>
                            <div class="status-info">
                                <i class="fa-solid fa-circle-info me-1"></i>
                                Select the current production status.
                            </div>
                        </div>
                    </div>
                </section>

                <div id="messageBox" role="alert" aria-live="polite"></div>

                <div class="button-area">
                    <div class="button-row">
                        <button type="button" id="createJobBtn" class="btn-create"
                                onclick="validateJobOrder()">
                            <i class="fa-solid fa-circle-plus"></i>
                            Create Job Order
                        </button>

                        <a href="ViewJobOrder.jsp" class="btn-view-jobs">
                            <i class="fa-solid fa-list-check"></i>
                            View All Job Orders
                        </a>
                    </div>

                    <div class="text-center">
                        <button type="button" class="btn-back"
                                onclick="window.history.back()">
                            <i class="fa-solid fa-arrow-left"></i>
                            Back
                        </button>
                    </div>
                </div>

            </form>
        </div>

        <footer class="job-footer">
            Smart Tool Room &amp; Production Management System
        </footer>
    </main>
</div>

<!-- Keep the existing JavaScript file -->
<script src="js/JobOrder.js?v=4"></script>

<script>
"use strict";

const CUSTOMER_LIST_URL = "http://localhost:8082/customer/view";
const MACHINE_LIST_URL = "http://localhost:8082/machine/view";

function getRecordId(record, camelName, snakeName) {
    if (record[camelName] != null) return record[camelName];
    return record[snakeName];
}

function loadDropdown(url, selectId, idCamel, idSnake, labelGetter, itemName) {
    const select = document.getElementById(selectId);

    fetch(url)
        .then(function(response) {
            if (!response.ok) throw new Error("HTTP " + response.status);
            return response.json();
        })
        .then(function(records) {
            select.innerHTML = '<option value="">Select ' + itemName + '</option>';

            if (!Array.isArray(records) || records.length === 0) {
                select.innerHTML =
                    '<option value="">No ' + itemName.toLowerCase() + ' records found</option>';
                return;
            }

            records.forEach(function(record) {
                const id = getRecordId(record, idCamel, idSnake);
                if (id == null) return;

                const option = document.createElement("option");
                option.value = id;
                option.textContent = labelGetter(record, id);
                select.appendChild(option);
            });

            if (select.options.length <= 1) {
                select.innerHTML = '<option value="">No valid records found</option>';
            }
        })
        .catch(function(error) {
            console.error("Load " + itemName + " error:", error);
            select.innerHTML =
                '<option value="">Unable to load ' + itemName.toLowerCase() + '</option>';
        });
}

document.addEventListener("DOMContentLoaded", function() {
    loadDropdown(
        CUSTOMER_LIST_URL,
        "customer_id",
        "customerId",
        "customer_id",
        function(customer, id) {
            const name = customer.name || customer.customerName || "Customer";
            return name + " (ID: " + id + ")";
        },
        "Customer"
    );

    loadDropdown(
        MACHINE_LIST_URL,
        "machine_id",
        "machineId",
        "machine_id",
        function(machine, id) {
            const name = machine.machineName || machine.machine_name || "Machine";
            const status = machine.status ? " - " + machine.status : "";
            return name + " (ID: " + id + ")" + status;
        },
        "Machine"
    );

    const dateElement = document.getElementById("order_date");
    if (dateElement && !dateElement.value) {
        const today = new Date();
        dateElement.value = new Date(
            today.getTime() - today.getTimezoneOffset() * 60000
        ).toISOString().slice(0, 10);
    }
});
</script>

</body>
</html>
