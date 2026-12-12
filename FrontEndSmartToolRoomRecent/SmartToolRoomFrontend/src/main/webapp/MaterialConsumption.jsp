
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Material Consumption | Smart Tool Room</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
:root {
    --purple: #7040f5;
    --purple-dark: #4d25c8;
    --purple-light: #f1edff;
    --navy: #172047;
    --muted: #7b87a6;
    --border: #e4e6f3;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
    color: var(--navy);
    min-height: 100vh;
    background:
        radial-gradient(circle at top left, #eae4ff, transparent 35%),
        linear-gradient(135deg, #f9f8ff, #eff2ff);
}

button, input {
    font-family: inherit;
}

/* Header */
.topbar {
    min-height: 82px;
    padding: 14px 5%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: white;
    background: linear-gradient(105deg, #19153e, #5025c6, #7440f5);
    box-shadow: 0 5px 22px rgba(53,33,122,.2);
}

.brand {
    display: flex;
    align-items: center;
    gap: 14px;
}

.brand-logo {
    width: 53px;
    height: 53px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 15px;
    color: #ffbd51;
    background: rgba(255,255,255,.15);
    border: 1px solid rgba(255,255,255,.2);
    font-size: 26px;
}

.brand h2 {
    font-size: 21px;
    font-weight: 800;
}

.brand p {
    margin-top: 3px;
    color: #e5ddff;
    font-size: 11px;
}

.header-tag {
    padding: 11px 18px;
    border-radius: 30px;
    background: rgba(255,255,255,.14);
    border: 1px solid rgba(255,255,255,.2);
    font-size: 12px;
    font-weight: 600;
}

/* Page */
.container {
    width: 92%;
    max-width: 1500px;
    margin: 28px auto 0;
}

.page-heading {
    display: grid;
    grid-template-columns: 1fr auto 1fr;
    align-items: center;
    gap: 18px;
    margin-bottom: 24px;
}

.heading-center {
    text-align: center;
}

.heading-center h1 {
    font-size: clamp(24px, 2.4vw, 34px);
    font-weight: 800;
    letter-spacing: -.7px;
}

.heading-center p {
    margin-top: 5px;
    color: var(--muted);
    font-size: 12px;
}

.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    border: none;
    border-radius: 11px;
    padding: 12px 18px;
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
    text-decoration: none;
    transition: .2s;
}

.btn:hover {
    transform: translateY(-2px);
}

.btn-back {
    justify-self: start;
    color: var(--navy);
    background: white;
    border: 1px solid #dedaf5;
    box-shadow: 0 5px 15px rgba(53,33,122,.06);
}

.btn-reset {
    justify-self: end;
    color: white;
    background: linear-gradient(110deg, #8050ff, #5529ce);
    box-shadow: 0 7px 18px rgba(100,56,225,.2);
}

/* Hero banner */
.hero {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    padding: 27px 30px;
    margin-bottom: 20px;
    border-radius: 19px;
    color: white;
    background: linear-gradient(110deg, #34216f, #7040df, #5269c6);
    box-shadow: 0 12px 27px rgba(65,48,145,.15);
}

.hero h2 {
    font-size: 22px;
    margin-bottom: 8px;
}

.hero p {
    max-width: 650px;
    color: #eee8ff;
    font-size: 12px;
    line-height: 1.9;
}

.hero-icon {
    width: 75px;
    height: 75px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 20px;
    background: rgba(255,255,255,.15);
    font-size: 37px;
}

/* Summary cards */
.stats {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 17px;
    margin-bottom: 21px;
}

.stat-card {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding: 22px;
    border-radius: 17px;
    background: white;
    border: 1px solid #e8e7f7;
    box-shadow: 0 8px 22px rgba(46,38,105,.04);
}

.stat-label {
    color: var(--muted);
    font-size: 10px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: .5px;
}

.stat-value {
    margin-top: 9px;
    font-size: 30px;
    font-weight: 800;
}

.stat-icon {
    width: 49px;
    height: 49px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 14px;
    font-size: 21px;
}

.stat-icon.purple {
    color: #7040f5;
    background: #f0eaff;
}

.stat-icon.orange {
    color: #e9800b;
    background: #fff0df;
}

.stat-icon.green {
    color: #18a75b;
    background: #e5f9ed;
}

/* History card */
.history-card {
    overflow: hidden;
    background: white;
    border: 1px solid #e6e5f5;
    border-radius: 19px;
    box-shadow: 0 12px 35px rgba(46,38,105,.06);
}

.history-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    flex-wrap: wrap;
    padding: 24px;
    border-bottom: 1px solid #ececf6;
}

.history-header h2 {
    font-size: 18px;
    font-weight: 800;
}

.history-header p {
    margin-top: 5px;
    color: var(--muted);
    font-size: 11px;
}

.tools {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 10px;
}

.search-wrap {
    display: flex;
    align-items: center;
    gap: 9px;
    min-width: 250px;
    padding: 0 13px;
    border: 1px solid #dfe3f3;
    border-radius: 10px;
    background: #fcfcff;
}

.search-wrap i {
    color: #897bb9;
}

.search-wrap input {
    width: 100%;
    height: 42px;
    outline: none;
    border: none;
    background: transparent;
    color: var(--navy);
    font-size: 11px;
}

.btn-refresh {
    color: white;
    background: #6336d8;
    padding: 12px 15px;
}

.btn-clear {
    color: #5d6380;
    background: #f1f2fa;
    padding: 12px 15px;
}

/* Table */
.table-container {
    width: 100%;
    overflow-x: auto;
    padding: 20px;
}

table {
    width: 100%;
    min-width: 570px;
    border-collapse: separate;
    border-spacing: 0;
}

thead th {
    padding: 16px;
    color: #657397;
    background: #f5f6fc;
    border-top: 1px solid #e7e9f4;
    border-bottom: 1px solid #e7e9f4;
    text-align: left;
    font-size: 10px;
    font-weight: 800;
    text-transform: uppercase;
    letter-spacing: .5px;
}

thead th:first-child {
    border-radius: 10px 0 0 0;
}

thead th:last-child {
    border-radius: 0 10px 0 0;
}

tbody td {
    padding: 17px 16px;
    border-bottom: 1px solid #eceef7;
    color: #354365;
    font-size: 12px;
}

tbody tr:hover {
    background: #faf9ff;
}

.id-badge {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 38px;
    padding: 7px 10px;
    color: #6336d8;
    background: #f0eaff;
    border-radius: 8px;
    font-weight: 700;
}

.quantity-badge {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 44px;
    padding: 8px 12px;
    color: #12824b;
    background: #e2f8ec;
    border-radius: 8px;
    font-weight: 800;
}

.empty-message {
    padding: 35px !important;
    color: #8993ae;
    text-align: center;
}

.table-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    flex-wrap: wrap;
    padding: 16px 24px;
    border-top: 1px solid #ececf6;
    color: var(--muted);
    font-size: 10px;
}

/* Navigation */
.quick-links {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 17px;
    margin-top: 20px;
}

.quick-card {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 17px;
    color: var(--navy);
    background: white;
    border: 1px solid #e8e7f7;
    border-radius: 15px;
    text-decoration: none;
    box-shadow: 0 7px 22px rgba(46,38,105,.04);
    transition: .2s;
}

.quick-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 24px rgba(46,38,105,.09);
}

.quick-icon {
    width: 45px;
    height: 45px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-size: 19px;
}

.quick-icon.purple {
    color: #7040f5;
    background: #f0eaff;
}

.quick-icon.orange {
    color: #e9800b;
    background: #fff0df;
}

.quick-icon.green {
    color: #18a75b;
    background: #e5f9ed;
}

.quick-text {
    flex: 1;
}

.quick-text h3 {
    font-size: 12px;
    margin-bottom: 4px;
}

.quick-text p {
    color: var(--muted);
    font-size: 9px;
    line-height: 1.6;
}

.quick-arrow {
    color: var(--purple);
}

.footer {
    padding: 22px 10px 16px;
    text-align: center;
    color: #7c89aa;
    font-size: 10px;
}

.footer i {
    color: var(--purple);
    margin-right: 5px;
}

/* Responsive */
@media(max-width: 900px) {
    .stats {
        grid-template-columns: 1fr;
    }

    .quick-links {
        grid-template-columns: 1fr;
    }

    .history-header {
        align-items: flex-start;
    }

    .tools {
        width: 100%;
    }

    .search-wrap {
        flex: 1;
        min-width: 180px;
    }
}

@media(max-width: 600px) {
    .topbar {
        padding: 13px 4%;
    }

    .brand-logo {
        width: 43px;
        height: 43px;
        font-size: 21px;
    }

    .brand h2 {
        font-size: 16px;
    }

    .brand p {
        font-size: 9px;
    }

    .header-tag {
        display: none;
    }

    .container {
        width: 94%;
        margin-top: 20px;
    }

    .page-heading {
        grid-template-columns: 1fr 1fr;
        gap: 12px;
    }

    .heading-center {
        grid-column: 1 / -1;
        grid-row: 1;
    }

    .btn-back {
        grid-column: 1;
        grid-row: 2;
    }

    .btn-reset {
        grid-column: 2;
        grid-row: 2;
    }

    .heading-center h1 {
        font-size: 25px;
    }

    .hero {
        padding: 20px;
    }

    .hero h2 {
        font-size: 18px;
    }

    .hero-icon {
        width: 52px;
        height: 52px;
        font-size: 25px;
    }

    .history-header {
        padding: 18px;
    }

    .table-container {
        padding: 12px;
    }

    .table-footer {
        padding: 14px;
    }
}
</style>
</head>

<body>

<header class="topbar">
    <div class="brand">
        <div class="brand-logo">
            <i class="fa-solid fa-gears"></i>
        </div>
        <div>
            <h2>Smart Tool Room</h2>
            <p>Production Management System</p>
        </div>
    </div>

    <div class="header-tag">
        <i class="fa-solid fa-chart-column"></i>
        &nbsp; Material Consumption
    </div>
</header>

<main class="container">

    <!-- Heading with Back and Reset -->
    <section class="page-heading">

        <button type="button" class="btn btn-back" onclick="goBack()">
            <i class="fa-solid fa-arrow-left"></i>
            Back
        </button>

        <div class="heading-center">
            <h1>Material Consumption</h1>
            <p>Monitor material usage across production jobs.</p>
        </div>

        <button type="button" class="btn btn-reset" onclick="resetSearch()">
            <i class="fa-solid fa-rotate-right"></i>
            Reset
        </button>

    </section>

    <!-- Hero -->
    <section class="hero">
        <div>
            <h2>Production Material Usage</h2>
            <p>
                Track allocated material quantities against job orders.
                Review job IDs, material IDs and quantities consumed.
            </p>
        </div>

        <div class="hero-icon">
            <i class="fa-solid fa-chart-column"></i>
        </div>
    </section>

    <!-- Statistics -->
    <section class="stats">

        <div class="stat-card">
            <div>
                <div class="stat-label">Total Records</div>
                <div class="stat-value" id="totalRecords">0</div>
            </div>
            <div class="stat-icon purple">
                <i class="fa-solid fa-clipboard-list"></i>
            </div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Unique Jobs</div>
                <div class="stat-value" id="uniqueJobs">0</div>
            </div>
            <div class="stat-icon orange">
                <i class="fa-solid fa-briefcase"></i>
            </div>
        </div>

        <div class="stat-card">
            <div>
                <div class="stat-label">Total Quantity Used</div>
                <div class="stat-value" id="totalQuantity">0</div>
            </div>
            <div class="stat-icon green">
                <i class="fa-solid fa-cube"></i>
            </div>
        </div>

    </section>

    <!-- Consumption history -->
    <section class="history-card">

        <div class="history-header">
            <div>
                <h2>Consumption History</h2>
                <p>Material usage records retrieved from the database.</p>
            </div>

            <div class="tools">

                <div class="search-wrap">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text"
                           id="searchInput"
                           placeholder="Search job or material ID..."
                           oninput="filterRecords()">
                </div>

                <button type="button" class="btn btn-clear"
                        onclick="resetSearch()">
                    <i class="fa-solid fa-xmark"></i>
                    Clear
                </button>

                <button type="button" class="btn btn-refresh"
                        onclick="loadConsumption()">
                    <i class="fa-solid fa-rotate"></i>
                    Refresh
                </button>

            </div>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Job ID</th>
                        <th>Material ID</th>
                        <th>Quantity Used</th>
                    </tr>
                </thead>

                <tbody id="consumptionTableBody">
                    <tr>
                        <td colspan="3" class="empty-message">
                            Loading consumption records...
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="table-footer">
            <span id="recordSummary">Loading records...</span>
            <span>
                <i class="fa-solid fa-database"></i>
                Live database records
            </span>
        </div>

    </section>

    <!-- Quick links -->
    <section class="quick-links">

        <a href="MaterialList.jsp" class="quick-card">
            <div class="quick-icon purple">
                <i class="fa-solid fa-list"></i>
            </div>
            <div class="quick-text">
                <h3>View Materials</h3>
                <p>Review available material stock.</p>
            </div>
            <i class="fa-solid fa-chevron-right quick-arrow"></i>
        </a>

        <a href="AllocateMaterial.jsp" class="quick-card">
            <div class="quick-icon orange">
                <i class="fa-solid fa-link"></i>
            </div>
            <div class="quick-text">
                <h3>Allocate Material</h3>
                <p>Assign materials to production jobs.</p>
            </div>
            <i class="fa-solid fa-chevron-right quick-arrow"></i>
        </a>

        <a href="AddMaterial.jsp" class="quick-card">
            <div class="quick-icon green">
                <i class="fa-solid fa-plus"></i>
            </div>
            <div class="quick-text">
                <h3>Add Material</h3>
                <p>Add new material to inventory.</p>
            </div>
            <i class="fa-solid fa-chevron-right quick-arrow"></i>
        </a>

    </section>

    <footer class="footer">
        <i class="fa-solid fa-gears"></i>
        Smart Tool Room &amp; Production Management System
    </footer>

</main>

<script src="js/Material.js"></script>

<script>
var consumptionRecords = [];
var isLoading = false;

function goBack() {
    if (window.history.length > 1) {
        window.history.back();
    } else {
        window.location.href = "AllocateMaterial.jsp";
    }
}

function resetSearch() {
    document.getElementById("searchInput").value = "";
    renderRecords(consumptionRecords);
}

function loadConsumption() {
    if (isLoading) {
        return;
    }

    isLoading = true;

    var tbody = document.getElementById("consumptionTableBody");
    tbody.innerHTML =
        '<tr><td colspan="3" class="empty-message">' +
        'Loading consumption records...</td></tr>';

    fetch("http://localhost:8082/material/consumption")
        .then(function(response) {
            if (!response.ok) {
                throw new Error("HTTP Error: " + response.status);
            }
            return response.json();
        })
        .then(function(data) {
            if (!Array.isArray(data)) {
                throw new Error("Invalid response from server.");
            }

            consumptionRecords = data;
            updateStatistics(data);
            renderRecords(data);
        })
        .catch(function(error) {
            console.error("Material Consumption Error:", error);

            tbody.innerHTML =
                '<tr><td colspan="3" class="empty-message">' +
                'Unable to load records. Check whether the backend is running on port 8082.' +
                '</td></tr>';

            document.getElementById("recordSummary").textContent =
                "Failed to load records.";
        })
        .finally(function() {
            isLoading = false;
        });
}

function updateStatistics(data) {
    var jobs = {};

    var totalQuantity = data.reduce(function(total, record) {
        var jobId = record.job_id;
        jobs[String(jobId)] = true;
        return total + (Number(record.quantity_used) || 0);
    }, 0);

    document.getElementById("totalRecords").textContent = data.length;
    document.getElementById("uniqueJobs").textContent =
        Object.keys(jobs).length;

    document.getElementById("totalQuantity").textContent =
        totalQuantity.toLocaleString("en-IN");
}

function renderRecords(data) {
    var tbody = document.getElementById("consumptionTableBody");
    var rows = "";

    if (data.length === 0) {
        rows =
            '<tr><td colspan="3" class="empty-message">' +
            '<i class="fa-solid fa-inbox"></i><br><br>' +
            'No material consumption records found.' +
            '</td></tr>';
    } else {
        data.forEach(function(record) {
            rows +=
                '<tr>' +
                    '<td><span class="id-badge">' +
                        escapeHTML(record.job_id) +
                    '</span></td>' +
                    '<td><span class="id-badge">' +
                        escapeHTML(record.material_id) +
                    '</span></td>' +
                    '<td><span class="quantity-badge">' +
                        escapeHTML(record.quantity_used) +
                    '</span></td>' +
                '</tr>';
        });
    }

    tbody.innerHTML = rows;

    document.getElementById("recordSummary").textContent =
        "Showing " + data.length + " of " +
        consumptionRecords.length + " records";
}

function filterRecords() {
    var searchValue = document.getElementById("searchInput")
        .value.trim().toLowerCase();

    var filtered = consumptionRecords.filter(function(record) {
        return String(record.job_id).toLowerCase().includes(searchValue) ||
               String(record.material_id).toLowerCase().includes(searchValue);
    });

    renderRecords(filtered);
}

function escapeHTML(value) {
    return String(value == null ? "" : value)
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
}

document.addEventListener("DOMContentLoaded", function() {
    loadConsumption();
});
</script>

</body>
</html>

