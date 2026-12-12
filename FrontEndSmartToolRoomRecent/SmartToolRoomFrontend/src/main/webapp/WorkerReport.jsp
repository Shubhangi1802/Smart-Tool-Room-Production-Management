
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Worker Report | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
      rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
:root {
    --purple: #7040df;
    --dark: #32145f;
    --light: #f0eaff;
    --text: #291747;
    --muted: #81769d;
    --border: #e7defb;
}

* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    color: var(--text);
    background: #f6f3fc;
}

.topbar {
    min-height: 70px;
    padding: 12px 4%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color: white;
    background: linear-gradient(110deg, #241044, #5424b8, #7545ef);
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
}

.brand i { font-size: 28px; }

.brand h2 {
    margin: 0;
    font-size: 19px;
    font-weight: 800;
}

.brand p {
    margin: 2px 0 0;
    font-size: 10px;
    letter-spacing: .7px;
}

.admin {
    display: flex;
    align-items: center;
    gap: 9px;
    font-weight: 700;
}

.admin i {
    display: grid;
    place-items: center;
    width: 36px;
    height: 36px;
    border-radius: 50%;
    color: var(--purple);
    background: white;
}

.container-report {
    max-width: 1450px;
    margin: auto;
    padding: 30px 25px 45px;
}

.report-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.report-heading h1 {
    margin: 0 0 6px;
    font-size: 28px;
    font-weight: 800;
}

.report-heading p {
    margin: 0;
    color: var(--muted);
    font-size: 14px;
}

.btn-purple {
    padding: 10px 15px;
    border: none;
    border-radius: 9px;
    color: white;
    background: linear-gradient(110deg, #7946ed, #5125bd);
    font-weight: 700;
}

.btn-purple:hover {
    color: white;
    background: #4920aa;
}

.btn-outline-purple {
    padding: 9px 14px;
    border: 1px solid #d9cafa;
    border-radius: 9px;
    color: var(--purple);
    background: white;
    font-weight: 700;
}

.btn-outline-purple:hover {
    background: var(--light);
}

.summary-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
    margin-bottom: 24px;
}

.summary-card {
    display: flex;
    align-items: center;
    gap: 15px;
    padding: 22px;
    border: 1px solid var(--border);
    border-radius: 15px;
    background: white;
    box-shadow: 0 5px 20px #32145f0b;
}

.summary-icon {
    width: 52px;
    height: 52px;
    display: grid;
    place-items: center;
    flex-shrink: 0;
    border-radius: 14px;
    color: var(--purple);
    background: var(--light);
    font-size: 24px;
}

.summary-label {
    color: var(--muted);
    font-size: 12px;
}

.summary-value {
    margin-top: 4px;
    font-size: 27px;
    font-weight: 800;
}

.section-card {
    margin-bottom: 24px;
    overflow: hidden;
    border: 1px solid var(--border);
    border-radius: 15px;
    background: white;
    box-shadow: 0 5px 20px #32145f0b;
}

.section-header {
    padding: 19px 23px;
    color: white;
    background: linear-gradient(110deg, #32145f, #7040df);
}

.section-header h2 {
    margin: 0;
    font-size: 17px;
    font-weight: 800;
}

.section-header p {
    margin: 5px 0 0;
    font-size: 12px;
    opacity: .85;
}

.section-body { padding: 22px; }

.chart-wrap {
    position: relative;
    width: 100%;
    max-width: 650px;
    height: 300px;
    margin: auto;
}

.toolbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
    margin-bottom: 18px;
}

.search-input {
    width: min(100%, 420px);
    min-height: 42px;
    border: 1px solid #ded3f6;
    border-radius: 9px;
    padding: 10px 13px;
    outline: none;
}

.search-input:focus {
    border-color: var(--purple);
    box-shadow: 0 0 0 3px #7040df1a;
}

.table-responsive { width: 100%; }

.worker-table {
    width: 100%;
    margin: 0;
    vertical-align: middle;
}

.worker-table th {
    padding: 15px;
    color: #665582;
    background: #f8f5ff;
    border-bottom: 1px solid var(--border);
    font-size: 11px;
    text-transform: uppercase;
    letter-spacing: .4px;
}

.worker-table td {
    padding: 15px;
    border-bottom: 1px solid #f0eafb;
    font-size: 13px;
}

.worker-table tbody tr:hover { background: #faf7ff; }

.worker-id, .skill-badge {
    display: inline-block;
    padding: 6px 10px;
    border-radius: 8px;
    color: #6033c5;
    background: var(--light);
    font-weight: 700;
}

.skill-badge {
    border-radius: 20px;
    font-size: 11px;
}

.report-meta {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 10px;
    padding: 15px 22px;
    color: var(--muted);
    background: #fcfaff;
    border-top: 1px solid var(--border);
    font-size: 12px;
}

.empty-cell {
    padding: 35px !important;
    color: var(--muted);
    text-align: center;
}

.page-footer {
    padding: 15px;
    color: var(--muted);
    text-align: center;
    font-size: 12px;
}

@media (max-width: 800px) {
    .summary-grid { grid-template-columns: 1fr; }
    .container-report { padding: 22px 13px; }
}

@media print {
    @page { size: A4 landscape; margin: 12mm; }

    body { background: white; }

    .topbar, .no-print, .toolbar, .page-footer {
        display: none !important;
    }

    .container-report {
        max-width: 100%;
        padding: 0;
    }

    .section-card, .summary-card {
        box-shadow: none;
        break-inside: avoid;
    }

    .section-header {
        background: #eee7ff !important;
        color: #32145f !important;
        print-color-adjust: exact;
        -webkit-print-color-adjust: exact;
    }

    .worker-table th {
        print-color-adjust: exact;
        -webkit-print-color-adjust: exact;
    }
}
</style>
</head>

<body>

<header class="topbar no-print">
    <div class="brand">
        <i class="bi bi-tools"></i>
        <div>
            <h2>TOOL ROOM</h2>
            <p>MANAGEMENT SYSTEM</p>
        </div>
    </div>
    <div class="admin">
        <i class="bi bi-person-fill"></i> Admin
    </div>
</header>

<main class="container-report">

    <section class="report-heading">
        <div>
            <h1><i class="bi bi-file-earmark-bar-graph"></i>
                Worker Report</h1>
            <p>Workforce summary, skill distribution and worker details</p>
        </div>

        <div class="d-flex flex-wrap gap-2 no-print">
            <button class="btn-outline-purple"
                    onclick="history.back()">
                <i class="bi bi-arrow-left"></i> Back
            </button>

            <button class="btn-purple" onclick="window.print()">
                <i class="bi bi-printer"></i> Print / Save PDF
            </button>
        </div>
    </section>

    <!-- REPORT INFORMATION -->

    <section class="section-card">
        <div class="section-body">
            <div class="row g-3">
                <div class="col-md-6">
                    <strong>Report Name:</strong> Workforce Summary Report
                </div>
                <div class="col-md-6 text-md-end">
                    <strong>Generated On:</strong>
                    <span id="generatedDate"></span>
                </div>
            </div>
        </div>
    </section>

    <!-- SUMMARY -->

    <section class="summary-grid">
        <div class="summary-card">
            <div class="summary-icon">
                <i class="bi bi-people-fill"></i>
            </div>
            <div>
                <div class="summary-label">Total Workers</div>
                <div class="summary-value" id="totalWorkers">0</div>
            </div>
        </div>

        <div class="summary-card">
            <div class="summary-icon">
                <i class="bi bi-tools"></i>
            </div>
            <div>
                <div class="summary-label">Different Skills</div>
                <div class="summary-value" id="totalSkills">0</div>
            </div>
        </div>

        <div class="summary-card">
            <div class="summary-icon">
                <i class="bi bi-clipboard-check"></i>
            </div>
            <div>
                <div class="summary-label">Report Status</div>
                <div class="summary-value" id="reportStatus"
                     style="font-size:21px">Loading...</div>
            </div>
        </div>
    </section>

    <!-- SKILL ANALYSIS -->

    <section class="section-card">
        <div class="section-header">
            <h2><i class="bi bi-pie-chart"></i>
                Worker Skill Distribution</h2>
            <p>Number of workers by skill</p>
        </div>

        <div class="section-body">
            <div id="chartMessage"
                 class="text-center text-secondary small mb-2">
                Loading skill data...
            </div>
            <div class="chart-wrap">
                <canvas id="skillChart"></canvas>
            </div>
        </div>
    </section>

    <!-- DETAILED REPORT -->

    <section class="section-card">
        <div class="section-header">
            <h2><i class="bi bi-table"></i> Detailed Worker Report</h2>
            <p>Worker identification and contact details</p>
        </div>

        <div class="section-body">

            <div class="toolbar no-print">
                <input type="search"
                       id="workerSearch"
                       class="search-input"
                       placeholder="Search worker ID, name, mobile, email or skill">

                <button class="btn-outline-purple"
                        id="refreshWorkers">
                    <i class="bi bi-arrow-clockwise"></i> Refresh
                </button>
            </div>

            <div id="workerMessage"
                 class="alert d-none"
                 role="status"></div>

            <div class="table-responsive">
                <table class="table worker-table">
                    <thead>
                        <tr>
                            <th>Sr. No.</th>
                            <th>Worker ID</th>
                            <th>Name</th>
                            <th>Mobile</th>
                            <th>Email</th>
                            <th>Skill</th>
                        </tr>
                    </thead>

                    <tbody id="workerTableBody">
                        <tr>
                            <td colspan="6" class="empty-cell">
                                Loading worker report...
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="report-meta">
            <span id="showingWorkers">Showing 0 workers</span>
            <span>Smart Tool Room &amp; Production Management System</span>
        </div>
    </section>

    <footer class="page-footer">
        Confidential Report · Smart Tool Room Management System
    </footer>

</main>

<script>
document.getElementById("generatedDate").textContent =
    new Date().toLocaleDateString("en-IN", {
        day: "2-digit",
        month: "long",
        year: "numeric"
    });
</script>

<script src="${pageContext.request.contextPath}/js/WorkerReport.js?v=3"></script>

</body>
</html>
