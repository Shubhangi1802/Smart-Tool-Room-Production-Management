
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Payment History | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

<style>
:root {
    --purple: #6938d9;
    --dark-purple: #38206f;
    --text: #1b2647;
    --muted: #78839b;
}

* { box-sizing: border-box; }

body {
    margin: 0;
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
    color: var(--text);
    background:
        radial-gradient(circle at top left, #ebe4ff, transparent 35%),
        linear-gradient(135deg, #f7f5ff, #f2f5ff);
}

/* Header */
.top-header {
    padding: 18px 5%;
    color: #fff;
    background: linear-gradient(115deg, #191536, #4825a7 58%, #7545ee);
    box-shadow: 0 5px 22px rgba(45, 28, 100, .18);
}

.brand {
    display: flex;
    align-items: center;
    gap: 13px;
}

.brand-icon {
    width: 48px;
    height: 48px;
    display: grid;
    place-items: center;
    border-radius: 14px;
    background: rgba(255,255,255,.15);
    border: 1px solid rgba(255,255,255,.25);
    font-size: 25px;
}

.brand-title {
    margin: 0;
    font-size: 23px;
    font-weight: 800;
}

.brand-subtitle {
    margin-top: 4px;
    font-size: 12px;
    opacity: .85;
}

.header-badge {
    padding: 10px 15px;
    border: 1px solid rgba(255,255,255,.28);
    border-radius: 30px;
    background: rgba(255,255,255,.12);
    font-size: 13px;
}

/* Main content */
.main-container {
    max-width: 1450px;
    margin: 34px auto 50px;
    padding: 0 28px;
}

.breadcrumb {
    margin-bottom: 20px;
    color: var(--muted);
    font-size: 13px;
}

.breadcrumb i { color: var(--purple); }

.page-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.page-heading h1 {
    margin: 0 0 7px;
    font-size: 30px;
    font-weight: 800;
}

.page-heading p {
    margin: 0;
    color: var(--muted);
    font-size: 14px;
}

.status-badge {
    padding: 11px 15px;
    border-radius: 12px;
    color: #5630b3;
    background: #eee7ff;
    font-size: 13px;
    font-weight: 700;
}

/* Hero banner */
.hero {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    padding: 26px 30px;
    margin-bottom: 23px;
    border-radius: 18px;
    color: white;
    background: linear-gradient(110deg, #30206f, #5830bd 60%, #7950e8);
    box-shadow: 0 12px 28px rgba(83,48,180,.17);
}

.hero h3 {
    margin: 0 0 8px;
    font-size: 21px;
    font-weight: 800;
}

.hero p {
    margin: 0;
    color: #eee8ff;
    font-size: 13px;
    line-height: 1.8;
}

.hero-icon {
    display: grid;
    place-items: center;
    flex-shrink: 0;
    width: 68px;
    height: 68px;
    border-radius: 19px;
    background: rgba(255,255,255,.15);
    font-size: 34px;
}

/* Summary cards */
.summary-card {
    height: 100%;
    padding: 22px;
    border: 1px solid #e8e2f6;
    border-radius: 17px;
    background: white;
    box-shadow: 0 7px 24px rgba(42,32,92,.05);
    transition: transform .2s, box-shadow .2s;
}

.summary-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 27px rgba(42,32,92,.1);
}

.summary-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 17px;
}

.summary-icon {
    display: grid;
    place-items: center;
    width: 47px;
    height: 47px;
    border-radius: 14px;
    font-size: 22px;
}

.purple-bg { color: #6336d2; background: #eee8ff; }
.green-bg { color: #168451; background: #ddf8e9; }
.orange-bg { color: #b66a0b; background: #fff0d9; }
.blue-bg { color: #2462c5; background: #e4efff; }

.summary-label {
    color: var(--muted);
    font-size: 12px;
    font-weight: 700;
    letter-spacing: .4px;
    text-transform: uppercase;
}

.summary-value {
    margin-top: 7px;
    color: var(--text);
    font-size: 26px;
    font-weight: 850;
    overflow-wrap: anywhere;
}

/* Payment table */
.payment-card {
    margin-top: 26px;
    overflow: hidden;
    border: 1px solid #e8e2f6;
    border-radius: 18px;
    background: white;
    box-shadow: 0 8px 27px rgba(42,32,92,.06);
}

.card-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 15px;
    padding: 23px 25px;
    border-bottom: 1px solid #eeeaf6;
}

.card-heading h3 {
    margin: 0 0 5px;
    font-size: 19px;
    font-weight: 800;
}

.card-heading p {
    margin: 0;
    color: var(--muted);
    font-size: 12px;
}

.toolbar {
    display: flex;
    flex-wrap: wrap;
    gap: 9px;
}

.search-box {
    position: relative;
    min-width: 250px;
}

.search-box i {
    position: absolute;
    top: 13px;
    left: 13px;
    color: #8c80b7;
}

.search-box input {
    width: 100%;
    height: 42px;
    padding: 9px 12px 9px 36px;
    border: 1px solid #ded8ef;
    border-radius: 10px;
    outline: none;
    font-size: 13px;
}

.search-box input:focus {
    border-color: var(--purple);
    box-shadow: 0 0 0 3px rgba(105,56,217,.1);
}

.tool-btn {
    height: 42px;
    padding: 9px 13px;
    border: 1px solid #e0d7f7;
    border-radius: 10px;
    color: #5530ad;
    background: #f1ecff;
    font-size: 13px;
    font-weight: 700;
}

.tool-btn:hover { background: #e5dcff; }

.table-responsive { padding: 20px 24px 5px; }

.payment-table {
    width: 100%;
    margin: 0;
    border-collapse: separate;
    border-spacing: 0;
}

.payment-table thead th {
    padding: 15px;
    border: none;
    color: white;
    background: #38216f;
    font-size: 12px;
    white-space: nowrap;
}

.payment-table thead th:first-child { border-radius: 10px 0 0 0; }
.payment-table thead th:last-child { border-radius: 0 10px 0 0; }

.payment-table tbody td {
    padding: 15px;
    border-bottom: 1px solid #eeeaf5;
    color: #45516d;
    font-size: 13px;
    vertical-align: middle;
}

.payment-table tbody tr:hover td { background: #faf8ff; }

.id-badge {
    display: inline-block;
    padding: 6px 10px;
    border-radius: 8px;
    color: #6036c8;
    background: #eee8ff;
    font-weight: 800;
}

.amount-badge {
    display: inline-block;
    padding: 7px 11px;
    border-radius: 8px;
    color: #167548;
    background: #dcfce7;
    font-weight: 800;
}

.mode-badge {
    display: inline-block;
    padding: 7px 11px;
    border-radius: 20px;
    color: #5034aa;
    background: #f0eaff;
    font-size: 11px;
    font-weight: 800;
}

.empty-row {
    padding: 34px 15px !important;
    text-align: center;
    color: var(--muted) !important;
}

.empty-row i {
    display: block;
    margin-bottom: 10px;
    color: #b5a6e9;
    font-size: 30px;
}

.table-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 12px;
    padding: 15px 25px 21px;
    color: var(--muted);
    font-size: 12px;
}

.footer-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
}

.back-btn, .reset-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 11px 15px;
    border-radius: 10px;
    font-size: 13px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
}

.back-btn {
    border: 1px solid transparent;
    color: white;
    background: linear-gradient(105deg, #7544eb, #4d28b8);
}

.back-btn:hover { color: white; background: #43209e; }

.reset-btn {
    border: 1px solid #dedfe9;
    color: #59647d;
    background: white;
}

.reset-btn:hover { background: #f5f3ff; }

.footer-note {
    padding-top: 24px;
    text-align: center;
    color: #8a90a5;
    font-size: 12px;
}

@media(max-width: 700px) {
    .top-header { padding: 16px 20px; }
    .header-badge { display: none; }
    .main-container { padding: 0 14px; margin-top: 24px; }
    .page-heading h1 { font-size: 25px; }
    .hero { padding: 22px; }
    .hero-icon { width: 54px; height: 54px; font-size: 27px; }
    .card-heading { padding: 19px; }
    .toolbar { width: 100%; }
    .search-box { min-width: 100%; }
    .toolbar .tool-btn { flex: 1; }
    .table-responsive { padding: 12px; }
    .payment-table { min-width: 720px; }
}

@media print {
    .top-header, .breadcrumb, .hero, .toolbar,
    .footer-actions, .footer-note { display: none !important; }
    body { background: white; }
    .main-container { margin: 0; max-width: 100%; }
    .payment-card, .summary-card { box-shadow: none; }
}
</style>
</head>

<body>

<header class="top-header">
    <div class="container-fluid d-flex justify-content-between align-items-center">
        <div class="brand">
            <div class="brand-icon"><i class="bi bi-gear-wide-connected"></i></div>
            <div>
                <h2 class="brand-title">Smart Tool Room</h2>
                <div class="brand-subtitle">Production Management System</div>
            </div>
        </div>
        <div class="header-badge">
            <i class="bi bi-shield-check me-2"></i>Payment Management
        </div>
    </div>
</header>

<main class="main-container">

    <div class="breadcrumb">
        <i class="bi bi-house-fill"></i>
        &nbsp; / &nbsp; Payments &nbsp; / &nbsp; <strong>Payment History</strong>
    </div>

    <div class="page-heading">
        <div>
            <h1>Payment History</h1>
            <p>View and search customer payments recorded in the system.</p>
        </div>
        <div class="status-badge">
            <i class="bi bi-receipt me-2"></i>Transaction Records
        </div>
    </div>

    <section class="hero">
        <div>
            <h3><i class="bi bi-wallet2 me-2"></i>Payment Transactions</h3>
            <p>
                Review payment history and transaction details.<br>
                Search by payment ID or invoice ID to find a specific record.
            </p>
        </div>
        <div class="hero-icon"><i class="bi bi-cash-stack"></i></div>
    </section>

    <!-- Summary cards are calculated from loaded table records -->
    <div class="row g-3">

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="summary-card">
                <div class="summary-top">
                    <span class="summary-icon purple-bg"><i class="bi bi-receipt"></i></span>
                </div>
                <div class="summary-label">Total Records</div>
                <div class="summary-value" id="totalPayments">0</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="summary-card">
                <div class="summary-top">
                    <span class="summary-icon green-bg"><i class="bi bi-currency-rupee"></i></span>
                </div>
                <div class="summary-label">Total Amount Received</div>
                <div class="summary-value" id="totalRevenue">₹ 0.00</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="summary-card">
                <div class="summary-top">
                    <span class="summary-icon orange-bg"><i class="bi bi-calendar-check"></i></span>
                </div>
                <div class="summary-label">Today's Payments</div>
                <div class="summary-value" id="todayPayments">0</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="summary-card">
                <div class="summary-top">
                    <span class="summary-icon blue-bg"><i class="bi bi-credit-card"></i></span>
                </div>
                <div class="summary-label">Payment Modes</div>
                <div class="summary-value" id="paymentModes">0</div>
            </div>
        </div>

    </div>

    <section class="payment-card">

        <div class="card-heading">
            <div>
                <h3><i class="bi bi-clock-history me-2" style="color:#6938d9"></i>Payment Records</h3>
                <p>Complete payment transaction history from the database.</p>
            </div>

            <div class="toolbar">
                <div class="search-box">
                    <i class="bi bi-search"></i>
                    <input type="search" id="searchPaymentId"
                           placeholder="Search payment ID or invoice ID...">
                </div>

                <button type="button" class="tool-btn" id="refreshBtn">
                    <i class="bi bi-arrow-clockwise me-1"></i>Refresh
                </button>
            </div>
        </div>

        <div id="pageMessage" class="px-4 pt-3" role="status" aria-live="polite"></div>

        <div class="table-responsive">
            <table class="table payment-table">
                <thead>
                    <tr>
                        <th>PAYMENT ID</th>
                        <th>INVOICE ID</th>
                        <th>PAID AMOUNT</th>
                        <th>PAYMENT DATE</th>
                        <th>PAYMENT MODE</th>
                        <th>ACTION</th>
                    </tr>
                </thead>
                <tbody id="paymentTableBody">
                    <tr>
                        <td colspan="6" class="empty-row">
                            <i class="bi bi-arrow-repeat"></i>
                            Loading payment records...
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="table-footer">
            <span id="recordCount">Payment history</span>

            <div class="footer-actions">
                <button type="button" class="reset-btn" id="resetBtn">
                    <i class="bi bi-arrow-counterclockwise"></i>Reset Search
                </button>

                <button type="button" class="reset-btn" onclick="window.print()">
                    <i class="bi bi-printer"></i>Print
                </button>

                <a href="AdminDashboard.jsp" class="back-btn">
                    <i class="bi bi-arrow-left"></i>Back to Dashboard
                </a>
            </div>
        </div>
    </section>

    <div class="footer-note">© Smart Tool Room · Production Management System</div>
</main>

<script src="js/ViewPayment.js"></script>

<script>
(function () {
    var tbody = document.getElementById("paymentTableBody");
    var searchInput = document.getElementById("searchPaymentId");
    var recordCount = document.getElementById("recordCount");
    var refreshBtn = document.getElementById("refreshBtn");

    function getRows() {
        return Array.from(tbody.querySelectorAll("tr")).filter(function (row) {
            return row.cells.length >= 5;
        });
    }

    function getCellText(row, index) {
        return row.cells[index] ? row.cells[index].textContent.trim() : "";
    }

    function updateSummary() {
        var rows = getRows();
        var total = 0;
        var todayCount = 0;
        var modes = {};

        var now = new Date();
        var today = now.getFullYear() + "-" +
            String(now.getMonth() + 1).padStart(2, "0") + "-" +
            String(now.getDate()).padStart(2, "0");

        rows.forEach(function (row) {
            var amountText = getCellText(row, 2).replace(/[₹,\s]/g, "");
            var amount = Number(amountText);

            if (Number.isFinite(amount)) {
                total += amount;
            }

            var dateText = getCellText(row, 3);
            var modeText = getCellText(row, 4).toLowerCase();

            modes[modeText] = true;

            // Works for ISO dates (yyyy-MM-dd); other display formats
            // need to be aligned with the date format returned by your API.
            if (dateText.indexOf(today) !== -1) {
                todayCount++;
            }
        });

        document.getElementById("totalPayments").textContent = rows.length;
        document.getElementById("totalRevenue").textContent =
            "₹ " + total.toLocaleString("en-IN", {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            });
        document.getElementById("todayPayments").textContent = todayCount;
        document.getElementById("paymentModes").textContent =
            Object.keys(modes).filter(function (mode) { return mode !== ""; }).length;
    }

    function enhanceRows() {
        getRows().forEach(function (row) {
            row.dataset.searchText = row.innerText.toLowerCase();

            if (!row.cells[0].querySelector(".id-badge")) {
                row.cells[0].innerHTML =
                    '<span class="id-badge">' + getCellText(row, 0) + '</span>';
            }

            if (!row.cells[2].querySelector(".amount-badge")) {
                row.cells[2].innerHTML =
                    '<span class="amount-badge">' + getCellText(row, 2) + '</span>';
            }

            if (!row.cells[4].querySelector(".mode-badge")) {
                row.cells[4].innerHTML =
                    '<span class="mode-badge">' + getCellText(row, 4) + '</span>';
            }
        });

        updateSummary();
        filterRows();
    }

    function filterRows() {
        var term = searchInput.value.trim().toLowerCase();
        var allRows = Array.from(tbody.querySelectorAll("tr"));
        var rows = getRows();
        var visible = 0;

        allRows.forEach(function (row) {
            if (row.cells.length < 5) {
                row.style.display = "";
                return;
            }

            var text = (row.dataset.searchText || row.innerText).toLowerCase();
            var show = text.indexOf(term) !== -1;
            row.style.display = show ? "" : "none";

            if (show) visible++;
        });

        recordCount.textContent =
            "Showing " + visible + " of " + rows.length + " payment record(s)";
    }

    searchInput.addEventListener("input", filterRows);

    document.getElementById("resetBtn").addEventListener("click", function () {
        searchInput.value = "";
        filterRows();
    });

    var refreshTimer;

    var observer = new MutationObserver(function () {
        clearTimeout(refreshTimer);
        refreshTimer = setTimeout(enhanceRows, 50);
    });

    observer.observe(tbody, { childList: true, subtree: true });

    refreshBtn.addEventListener("click", function () {
        refreshBtn.disabled = true;
        refreshBtn.innerHTML =
            '<span class="spinner-border spinner-border-sm me-1"></span>Refreshing';

        /*
         * If ViewPayment.js has a loader function, call it.
         * Otherwise reload the page to run the existing page loader again.
         */
        if (typeof window.viewPayments === "function") {
            window.viewPayments();
        } else if (typeof window.loadPayments === "function") {
            window.loadPayments();
        } else if (typeof window.fetchPayments === "function") {
            window.fetchPayments();
        } else {
            window.location.reload();
            return;
        }

        setTimeout(function () {
            enhanceRows();
            refreshBtn.disabled = false;
            refreshBtn.innerHTML =
                '<i class="bi bi-arrow-clockwise me-1"></i>Refresh';
        }, 1000);
    });

    enhanceRows();
})();
</script>

</body>
</html>
