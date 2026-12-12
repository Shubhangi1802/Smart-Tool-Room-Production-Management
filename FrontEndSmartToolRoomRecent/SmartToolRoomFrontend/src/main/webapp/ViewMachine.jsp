
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Machines | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
    color: #241342;
    background:
        radial-gradient(circle at 5% 5%, rgba(168,85,247,.15), transparent 30%),
        radial-gradient(circle at 95% 95%, rgba(124,58,237,.13), transparent 32%),
        linear-gradient(135deg,#f9f7ff,#efedff);
}

.main-container {
    width: 94%;
    max-width: 1350px;
    margin: 35px auto;
}

.machine-card {
    overflow: hidden;
    background: rgba(255,255,255,.97);
    border: 1px solid #e9e1fb;
    border-radius: 24px;
    box-shadow: 0 22px 60px rgba(54,24,103,.13);
}

/* Header */
.card-header-custom {
    position: relative;
    overflow: hidden;
    padding: 30px 35px;
    color: white;
    background: linear-gradient(120deg,#29104d,#5b21b6 58%,#9333ea);
}

.card-header-custom::before,
.card-header-custom::after {
    position: absolute;
    content: "";
    border: 1px solid rgba(255,255,255,.14);
    border-radius: 50%;
    pointer-events: none;
}

.card-header-custom::before {
    width: 250px;
    height: 250px;
    top: -170px;
    right: 5%;
}

.card-header-custom::after {
    width: 180px;
    height: 180px;
    bottom: -135px;
    right: 25%;
}

.header-content {
    position: relative;
    z-index: 1;
    display: flex;
    align-items: center;
    gap: 18px;
}

.header-icon {
    width: 68px;
    height: 68px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 20px;
    font-size: 27px;
    color: white;
    background: rgba(255,255,255,.15);
    border: 1px solid rgba(255,255,255,.25);
    box-shadow: 0 8px 22px rgba(25,10,55,.14);
}

.header-text h1 {
    margin: 0;
    font-size: 29px;
    font-weight: 800;
    letter-spacing: -.5px;
}

.header-text p {
    margin: 7px 0 0;
    color: #eadfff;
    font-size: 13px;
}

.header-tag {
    margin-top: 12px;
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 6px 12px;
    border: 1px solid rgba(255,255,255,.22);
    border-radius: 20px;
    background: rgba(255,255,255,.10);
    font-size: 11px;
}

/* Body */
.card-body-custom {
    padding: 28px;
}

.section-heading {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 17px;
    color: #35105f;
    font-size: 16px;
    font-weight: 800;
}

.section-heading i {
    width: 35px;
    height: 35px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #7c3aed;
    background: #f1e9ff;
    border-radius: 11px;
}

.search-panel {
    padding: 23px;
    margin-bottom: 25px;
    background: linear-gradient(135deg,#fcfaff,#f7f2ff);
    border: 1px solid #e9ddff;
    border-radius: 18px;
}

.form-label {
    margin-bottom: 8px;
    color: #493263;
    font-size: 12px;
    font-weight: 700;
}

.form-control,
.form-select {
    height: 46px;
    border: 1px solid #ddd2f7;
    border-radius: 11px;
    color: #2f1c48;
    background-color: white;
    font-size: 13px;
    box-shadow: none;
    transition: .2s ease;
}

.form-control:focus,
.form-select:focus {
    border-color: #8b5cf6;
    box-shadow: 0 0 0 4px rgba(139,92,246,.12);
}

.action-btn {
    width: 100%;
    height: 46px;
    border: 0;
    border-radius: 11px;
    font-size: 12px;
    font-weight: 750;
    transition: .2s ease;
}

.action-btn:hover {
    transform: translateY(-2px);
}

.btn-search {
    color: white;
    background: linear-gradient(120deg,#5b21b6,#7c3aed);
    box-shadow: 0 6px 14px rgba(91,33,182,.18);
}

.btn-track {
    color: white;
    background: linear-gradient(120deg,#9333ea,#a855f7);
}

.btn-reset {
    color: #5b21b6;
    background: #eee7fb;
    border: 1px solid #e1d5f8;
}

.btn-reset:hover { background: #e2d5fa; }

/* Table section */
.table-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
    margin-bottom: 15px;
}

.table-heading .section-heading { margin: 0; }

.table-note {
    color: #9283a8;
    font-size: 11px;
}

.table-wrapper {
    overflow-x: auto;
    border: 1px solid #e9e2f3;
    border-radius: 15px;
}

.machine-table {
    min-width: 760px;
    margin: 0;
    vertical-align: middle;
}

.machine-table thead th {
    padding: 16px 14px;
    color: #fff;
    background: linear-gradient(110deg,#29104d,#4c1d95);
    border: none;
    font-size: 12px;
    font-weight: 700;
    white-space: nowrap;
}

.machine-table tbody td {
    padding: 15px 14px;
    color: #443451;
    border-color: #f0ebf7;
    font-size: 12px;
}

.machine-table tbody tr {
    transition: background .2s ease;
}

.machine-table tbody tr:hover {
    background: #faf6ff;
}

.machine-table tbody tr:last-child td {
    border-bottom: none;
}

.machine-table tbody td:first-child {
    color: #6d28d9;
    font-weight: 800;
}

.status-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 7px 11px;
    border-radius: 20px;
    background: #f1e8ff;
    color: #6d28d9;
    font-size: 10px;
    font-weight: 800;
    white-space: nowrap;
}

.btn-edit,
.btn-delete {
    padding: 7px 11px;
    border: none;
    border-radius: 8px;
    font-size: 11px;
    font-weight: 700;
    transition: .2s ease;
}

.btn-edit {
    color: #573100;
    background: #ffdc79;
}

.btn-edit:hover {
    color: #573100;
    background: #ffc83d;
    transform: translateY(-1px);
}

.btn-delete {
    color: white;
    background: #f04462;
}

.btn-delete:hover {
    color: white;
    background: #d92d50;
    transform: translateY(-1px);
}

/* Footer and navigation */
.bottom-actions {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 14px;
    margin-top: 25px;
}

.system-note {
    color: #8e81a1;
    font-size: 11px;
}

.btn-back,
.btn-add-machine {
    padding: 11px 17px;
    border: none;
    border-radius: 11px;
    font-size: 12px;
    font-weight: 750;
    transition: .2s ease;
}

.btn-back {
    color: #5b21b6;
    background: #f0e9fb;
}

.btn-add-machine {
    color: white;
    background: linear-gradient(120deg,#7c3aed,#9333ea);
    box-shadow: 0 6px 15px rgba(124,58,237,.17);
}

.btn-back:hover,
.btn-add-machine:hover {
    transform: translateY(-2px);
}

.card-footer-custom {
    padding: 16px;
    text-align: center;
    color: #8d7fa2;
    background: #faf8ff;
    border-top: 1px solid #eee7fb;
    font-size: 11px;
}

@media (max-width: 768px) {
    .main-container {
        width: 96%;
        margin: 18px auto;
    }

    .card-header-custom { padding: 24px 20px; }
    .header-content { align-items: flex-start; }
    .header-icon { width: 55px; height: 55px; }
    .header-text h1 { font-size: 23px; }
    .card-body-custom { padding: 18px; }
    .search-panel { padding: 17px; }
    .bottom-actions { align-items: stretch; flex-direction: column; }
}
</style>
</head>

<body>

<div class="main-container">
    <main class="machine-card">

        <header class="card-header-custom">
            <div class="header-content">
                <div class="header-icon">
                    <i class="fa-solid fa-industry"></i>
                </div>
                <div class="header-text">
                    <h1>View Machines</h1>
                    <p>Monitor, search and manage your production machines.</p>
                    <span class="header-tag">
                        <i class="fa-solid fa-shield-halved"></i>
                        Smart Tool Room Management
                    </span>
                </div>
            </div>
        </header>

        <section class="card-body-custom">

            <div class="search-panel">
                <div class="section-heading">
                    <i class="fa-solid fa-sliders"></i>
                    Search &amp; Track Machines
                </div>

                <div class="row g-3 align-items-end">

                    <div class="col-lg-3 col-md-6">
                        <label for="searchId" class="form-label">Machine ID</label>
                        <input type="number" id="searchId" class="form-control"
                               placeholder="Enter machine ID" min="1">
                    </div>

                    <div class="col-lg-2 col-md-6">
                        <label class="form-label d-none d-lg-block">&nbsp;</label>
                        <button type="button" class="action-btn btn-search"
                                onclick="searchMachine()">
                            <i class="fa-solid fa-magnifying-glass me-2"></i>Search
                        </button>
                    </div>

                    <div class="col-lg-3 col-md-6">
                        <label for="machineStatus" class="form-label">Machine Status</label>
                        <select id="machineStatus" class="form-select">
                            <option value="Available">Available</option>
                            <option value="Busy">Busy</option>
                            <option value="Maintenance">Maintenance</option>
                        </select>
                    </div>

                    <div class="col-lg-2 col-md-6">
                        <label class="form-label d-none d-lg-block">&nbsp;</label>
                        <button type="button" class="action-btn btn-track"
                                onclick="trackStatus()">
                            <i class="fa-solid fa-chart-line me-2"></i>Track
                        </button>
                    </div>

                    <div class="col-lg-2 col-md-6">
                        <label class="form-label d-none d-lg-block">&nbsp;</label>
                        <button type="button" class="action-btn btn-reset"
                                onclick="resetMachineSearch()">
                            <i class="fa-solid fa-rotate-left me-2"></i>Reset
                        </button>
                    </div>

                </div>
            </div>

            <div class="table-heading">
                <div class="section-heading">
                    <i class="fa-solid fa-list-check"></i>
                    Machine Inventory
                </div>
                <span class="table-note">
                    <i class="fa-solid fa-circle-info me-1"></i>
                    Use Edit or Delete to manage a machine
                </span>
            </div>

            <div class="table-wrapper">
                <table class="table machine-table text-center">
                    <thead>
                        <tr>
                            <th><i class="fa-solid fa-hashtag me-1"></i> Machine ID</th>
                            <th><i class="fa-solid fa-gears me-1"></i> Machine Name</th>
                            <th><i class="fa-solid fa-screwdriver-wrench me-1"></i> Machine Type</th>
                            <th><i class="fa-solid fa-circle-check me-1"></i> Status</th>
                            <th><i class="fa-solid fa-sliders me-1"></i> Actions</th>
                        </tr>
                    </thead>
                    <tbody id="machineData">
                        <tr>
                            <td colspan="5" class="text-center py-4">
                                <i class="fa-solid fa-spinner fa-spin me-2"></i>
                                Loading machines...
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="bottom-actions">
                <span class="system-note">
                    <i class="fa-solid fa-lock me-1"></i>
                    Smart Tool Room &amp; Production Management System
                </span>

                <div class="d-flex flex-wrap gap-2">
                    <button type="button" class="btn-back"
                            onclick="window.location.href='AdminDashboard.jsp'">
                        <i class="fa-solid fa-arrow-left me-2"></i>Dashboard
                    </button>

                    <button type="button" class="btn-add-machine"
                            onclick="window.location.href='AddMachine.jsp'">
                        <i class="fa-solid fa-plus me-2"></i>Add Machine
                    </button>
                </div>
            </div>

        </section>

        <footer class="card-footer-custom">
            © Smart Tool Room | Production Management System
        </footer>

    </main>
</div>

<!-- Existing functionality -->
<script src="js/machine.js"></script>

<script>
function resetMachineSearch() {
    document.getElementById("searchId").value = "";
    document.getElementById("machineStatus").value = "Available";

    if (typeof viewMachine === "function") {
        viewMachine();
    }
}

document.addEventListener("DOMContentLoaded", function () {
    if (typeof viewMachine === "function") {
        viewMachine();
    } else {
        document.getElementById("machineData").innerHTML =
            '<tr><td colspan="5" class="text-center text-danger py-4">' +
            'Machine loading function viewMachine() was not found in machine.js.' +
            '</td></tr>';
        console.error("viewMachine() is missing from js/machine.js");
    }
});
</script>

</body>
</html>
