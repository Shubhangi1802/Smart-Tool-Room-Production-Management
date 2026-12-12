<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Worker Management | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">
</head>
<style>

:root {
    --purple: #35165f;
    --purple-light: #7542ed;
    --lavender: #f0e9ff;
    --orange-light: #fff0df;
    --text: #241d2c;
    --muted: #786b8b;
    --border: #e7e0ed;
    --white: #ffffff;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #fbfaff;
    color: var(--text);
    font-family: Arial, Helvetica, sans-serif;
}

.page-shell {
    max-width: 1250px;
    margin: 24px auto;
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 8px 30px rgba(53, 22, 95, 0.07);
}

.report-header {
    background: var(--purple);
    color: white;
    padding: 24px 30px;
    display: flex;
    align-items: center;
    gap: 15px;
}

.header-icon {
    font-size: 32px;
}

.report-header h1 {
    font-size: 27px;
    font-weight: 700;
    margin: 0 0 8px;
}

.report-header p {
    color: #e0d4f7;
    margin: 0;
    font-size: 15px;
}

.header-badge {
    margin-left: auto;
    padding: 8px 13px;
    border: 1px solid #8066a3;
    border-radius: 20px;
    color: #f0e9ff;
    font-size: 11px;
    letter-spacing: 1px;
}

.content-area {
    padding: 25px;
}

.page-actions,
.table-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 16px;
    margin-bottom: 20px;
}

.page-actions h2,
.table-heading h3,
.analysis-section h3 {
    margin: 0 0 7px;
    font-size: 21px;
    font-weight: 700;
}

.page-actions p,
.table-heading p {
    color: var(--muted);
    font-size: 14px;
    margin: 0;
}

.action-buttons {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

.btn-purple {
    background: var(--purple-light);
    color: white;
    border: 1px solid var(--purple-light);
}

.btn-purple:hover {
    background: var(--purple);
    color: white;
}

.btn-outline-purple {
    color: var(--purple-light);
    border: 1px solid #d4c2fa;
    background: white;
}

.btn-outline-purple:hover {
    background: var(--lavender);
    color: var(--purple);
}

.summary-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 16px;
    margin-bottom: 24px;
}

.summary-card {
    min-height: 132px;
    padding: 19px;
    border-radius: 12px;
}

.lavender-card {
    background: var(--lavender);
}

.orange-card {
    background: var(--orange-light);
}

.summary-icon {
    font-size: 23px;
    color: var(--purple-light);
    margin-bottom: 5px;
}

.orange-icon {
    color: #c66b00;
}

.summary-label {
    color: #76628f;
    font-size: 16px;
}

.summary-value {
    font-size: 30px;
    font-weight: 700;
    color: var(--purple);
    margin-top: 5px;
}

.analysis-section {
    margin-bottom: 27px;
}

.analysis-section h3 {
    margin-bottom: 16px;
}

.analysis-card {
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 20px 16px;
}

.skill-row {
    margin-bottom: 19px;
}

.skill-row:last-child {
    margin-bottom: 0;
}

.skill-row-heading {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 9px;
    font-size: 15px;
}

.skill-count {
    color: var(--purple-light);
    white-space: nowrap;
}

.skill-track {
    height: 10px;
    background: #eee7ff;
    border-radius: 20px;
    overflow: hidden;
}

.skill-fill {
    height: 100%;
    background: var(--purple-light);
    border-radius: 20px;
    transition: width 0.3s ease;
}

.workers-section {
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 20px;
}

.table-heading {
    margin-bottom: 18px;
}

.record-count {
    color: var(--purple-light);
    background: var(--lavender);
    border-radius: 20px;
    padding: 7px 12px;
    font-size: 13px;
    white-space: nowrap;
}

.search-toolbar {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 18px;
    flex-wrap: wrap;
}

.search-box {
    flex: 1;
    min-width: 220px;
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 10px 13px;
    border: 1px solid var(--border);
    border-radius: 8px;
    color: var(--purple-light);
}

.search-box input {
    width: 100%;
    border: none;
    outline: none;
    background: transparent;
    color: var(--text);
    font-size: 14px;
}

.table-responsive {
    border: 1px solid var(--border);
    border-radius: 9px;
}

.worker-table {
    margin: 0;
    vertical-align: middle;
}

.worker-table thead th {
    background: #f4efff;
    color: var(--purple);
    font-size: 13px;
    font-weight: 700;
    padding: 15px 12px;
    white-space: nowrap;
    border-bottom: 1px solid #e6dcf8;
}

.worker-table tbody td {
    padding: 14px 12px;
    font-size: 13px;
    border-color: #f0eaf6;
}

.worker-table tbody tr:hover td {
    background: #fcfaff;
}

.worker-id {
    color: var(--purple-light);
    font-weight: 700;
}

.worker-name {
    font-weight: 600;
}

.skill-pill {
    display: inline-block;
    padding: 5px 10px;
    border-radius: 20px;
    background: var(--lavender);
    color: var(--purple);
    font-size: 12px;
    white-space: nowrap;
}

.action-cell {
    min-width: 210px;
    white-space: nowrap;
}

.action-cell .btn {
    margin: 2px;
    font-size: 12px;
}

.message-box {
    padding: 12px 15px;
    margin-bottom: 18px;
    border-radius: 8px;
    background: var(--lavender);
    color: var(--purple);
}

.message-box.error {
    background: #fff0f0;
    color: #a51d2d;
}

.empty-state {
    text-align: center;
    color: var(--muted);
    padding: 20px 0;
    margin: 0;
}

.worker-modal {
    border: 0;
    border-radius: 13px;
    overflow: hidden;
}

.modal-purple-header {
    background: var(--purple);
    color: white;
    padding: 20px;
}

.modal-purple-header small {
    display: block;
    margin-top: 5px;
    color: #dfd2f5;
}

.worker-modal .modal-body {
    padding: 22px;
}

.worker-modal .form-label {
    font-size: 14px;
    font-weight: 600;
    color: var(--purple);
}

.worker-modal .form-control {
    padding: 10px 12px;
    border-color: var(--border);
}

.worker-modal .form-control:focus {
    border-color: var(--purple-light);
    box-shadow: 0 0 0 3px rgba(117, 66, 237, 0.12);
}

.worker-modal .modal-footer {
    border-top: 1px solid var(--border);
    padding: 15px 22px;
}

@media (max-width: 768px) {
    .page-shell {
        margin: 10px;
    }

    .content-area {
        padding: 15px;
    }

    .report-header {
        padding: 20px 16px;
    }

    .report-header h1 {
        font-size: 22px;
    }

    .header-badge {
        display: none;
    }

    .page-actions,
    .table-heading {
        align-items: flex-start;
        flex-direction: column;
    }

    .summary-grid {
        grid-template-columns: 1fr;
    }

    .action-buttons {
        width: 100%;
    }

    .search-box {
        flex-basis: 100%;
    }

    .workers-section {
        padding: 12px;
    }
}

@media print {
    body {
        background: white;
    }

    .page-shell {
        max-width: none;
        margin: 0;
        border: none;
        box-shadow: none;
    }

    .page-actions .action-buttons,
    .search-toolbar,
    .action-cell,
    .header-badge {
        display: none !important;
    }

    .content-area {
        padding: 12px;
    }

    .worker-table {
        font-size: 10px;
    }

    .report-header {
        print-color-adjust: exact;
        -webkit-print-color-adjust: exact;
    }
}
</style>
<body>

<div class="page-shell">

    <header class="report-header">
        <div class="header-icon"><i class="bi bi-people-fill"></i></div>
        <div>
            <h1>Worker Management</h1>
            <p>Workforce Summary &amp; Performance Management</p>
        </div>
        <span class="header-badge">TOOL ROOM</span>
    </header>

    <main class="content-area">

        <div class="page-actions">
            <div>
                <h2>Workforce Overview</h2>
                <p>Manage workers, skills and workforce details.</p>
            </div>
            <div class="action-buttons">
                <button class="btn btn-outline-purple" onclick="loadWorkers()">
                    <i class="bi bi-arrow-clockwise"></i> Refresh
                </button>
                <button class="btn btn-purple" onclick="openAddForm()">
                    <i class="bi bi-person-plus-fill"></i> Add Worker
                </button>
            </div>
        </div>

        <div id="messageBox" class="message-box" hidden></div>

        <section class="summary-grid">
            <div class="summary-card lavender-card">
                <div class="summary-icon"><i class="bi bi-people"></i></div>
                <div class="summary-label">Total Workers</div>
                <div class="summary-value" id="totalWorkers">0</div>
            </div>

            <div class="summary-card orange-card">
                <div class="summary-icon orange-icon">
                    <i class="bi bi-wrench-adjustable"></i>
                </div>
                <div class="summary-label">Different Skills</div>
                <div class="summary-value" id="differentSkills">0</div>
            </div>
        </section>

        <section class="analysis-section">
            <h3><i class="bi bi-bar-chart-line"></i> Workforce Analysis</h3>
            <div class="analysis-card" id="skillAnalysis">
                <p class="empty-state">Loading skill analysis...</p>
            </div>
        </section>

        <section class="workers-section">
            <div class="table-heading">
                <div>
                    <h3><i class="bi bi-person-lines-fill"></i> Worker Details</h3>
                    <p>View and manage registered workers.</p>
                </div>
                <span class="record-count" id="displayedWorkers">0 workers</span>
            </div>

            <div class="search-toolbar">
                <div class="search-box">
                    <i class="bi bi-search"></i>
                    <input type="text" id="workerSearch"
                           placeholder="Search by ID, name, mobile, email or skill..."
                           oninput="filterWorkers()">
                </div>
                <button class="btn btn-outline-purple" onclick="clearSearch()">
                    Clear Search
                </button>
                <button class="btn btn-outline-secondary" onclick="window.print()">
                    <i class="bi bi-printer"></i> Print
                </button>
            </div>

            <div class="table-responsive">
                <table class="table worker-table">
                    <thead>
                        <tr>
                            <th>Worker ID</th>
                            <th>Name</th>
                            <th>Mobile</th>
                            <th>Email</th>
                            <th>Skill</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="workerData">
                        <tr><td colspan="6" class="text-center py-4">
                            Loading workers...
                        </td></tr>
                    </tbody>
                </table>
            </div>
        </section>
    </main>
</div>

<!-- ADD / EDIT WORKER MODAL -->
<div class="modal fade" id="workerModal" tabindex="-1"
     aria-labelledby="workerModalTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content worker-modal">
            <div class="modal-header modal-purple-header">
                <div>
                    <h5 class="modal-title" id="workerModalTitle">Add New Worker</h5>
                    <small>Enter the worker details below.</small>
                </div>
                <button type="button" class="btn-close btn-close-white"
                        data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <form id="workerForm" onsubmit="saveWorker(event)">
                <div class="modal-body">
                    <input type="hidden" id="workerId">

                    <div class="mb-3">
                        <label for="workerName" class="form-label">Worker Name</label>
                        <input type="text" class="form-control" id="workerName"
                               placeholder="Enter full name" required>
                    </div>

                    <div class="mb-3">
                        <label for="workerMobile" class="form-label">Mobile Number</label>
                        <input type="text" class="form-control" id="workerMobile"
                               maxlength="10" inputmode="numeric"
                               placeholder="10-digit mobile number" required>
                    </div>

                    <div class="mb-3">
                        <label for="workerEmail" class="form-label">Email Address</label>
                        <input type="email" class="form-control" id="workerEmail"
                               placeholder="example@email.com" required>
                    </div>

                    <div class="mb-3">
                        <label for="workerSkill" class="form-label">Worker Skill</label>
                        <input type="text" class="form-control" id="workerSkill"
                               placeholder="e.g. CNC Operator" required>
                    </div>

                    <div id="credentialsFields">
                        <div class="mb-3">
                            <label for="workerUsername" class="form-label">Username</label>
                            <input type="text" class="form-control" id="workerUsername"
                                   placeholder="Automatically generated" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="workerPassword" class="form-label">Password</label>
                            <input type="text" class="form-control" id="workerPassword"
                                   placeholder="Automatically generated" readonly>
                        </div>
                        <small class="text-muted">
                            Login credentials are generated from the name and mobile number.
                        </small>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-light"
                            data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-purple" id="saveWorkerButton">
                        Save Worker
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- ASSIGN SKILL MODAL -->
<div class="modal fade" id="skillModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content worker-modal">
            <div class="modal-header modal-purple-header">
                <h5 class="modal-title">Assign Worker Skill</h5>
                <button type="button" class="btn-close btn-close-white"
                        data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form onsubmit="saveSkill(event)">
                <div class="modal-body">
                    <input type="hidden" id="skillWorkerId">
                    <label for="newSkill" class="form-label">Skill</label>
                    <input type="text" class="form-control" id="newSkill"
                           placeholder="Enter worker skill" required>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light"
                            data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-purple">Assign Skill</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/js/worker.js"></script>
</body>
</html>
