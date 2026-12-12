
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Payment History | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <style>
        :root {
            --navy: #241044;
            --purple: #7040df;
            --purple-dark: #5125b8;
            --purple-light: #f1eaff;
            --bg: #f6f2ff;
            --text: #281747;
            --muted: #81769d;
            --border: #e7defb;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: "Segoe UI", Arial, sans-serif;
            color: var(--text);
            background: linear-gradient(135deg, #f5f0ff, #faf8ff, #fff7f2);
        }

        /* HEADER */

        .topbar {
            min-height: 72px;
            padding: 12px 4%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            color: white;
            background: linear-gradient(110deg, #241044, #5424b8, #7545ef);
            box-shadow: 0 4px 18px rgba(70, 35, 140, .15);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-icon {
            font-size: 28px;
            color: white;
        }

        .brand-title {
            margin: 0;
            font-size: 19px;
            font-weight: 800;
            letter-spacing: .3px;
        }

        .brand-subtitle {
            margin: 2px 0 0;
            font-size: 10px;
            letter-spacing: .7px;
            opacity: .85;
        }

        .admin-label {
            display: flex;
            align-items: center;
            gap: 9px;
            font-size: 13px;
            font-weight: 700;
        }

        .admin-avatar {
            width: 37px;
            height: 37px;
            display: grid;
            place-items: center;
            border-radius: 50%;
            background: white;
            color: #6335cf;
            font-size: 18px;
        }

        /* PAGE */

        .page-container {
            max-width: 1600px;
            margin: 0 auto;
            padding: 32px 28px 45px;
        }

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
            font-size: 28px;
            font-weight: 800;
            color: #28154c;
        }

        .page-heading p {
            margin: 0;
            color: var(--muted);
            font-size: 14px;
        }

        /* BUTTONS */

        .btn-back,
        .btn-refresh {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 10px 15px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            transition: .2s;
        }

        .btn-back {
            color: #6031c5;
            background: white;
            border: 1px solid #e2d6ff;
            text-decoration: none;
        }

        .btn-back:hover {
            color: #4a20a9;
            background: #f1eaff;
        }

        .btn-refresh {
            color: white;
            background: linear-gradient(105deg, #7946ed, #5125bd);
            border: none;
        }

        .btn-refresh:hover {
            color: white;
            background: #4920aa;
        }

        /* SUMMARY CARDS */

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 25px;
        }

        .summary-card {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 22px;
            border: 1px solid var(--border);
            border-radius: 16px;
            background: white;
            box-shadow: 0 7px 22px rgba(67, 36, 125, .055);
        }

        .summary-icon {
            width: 52px;
            height: 52px;
            display: grid;
            place-items: center;
            flex-shrink: 0;
            border-radius: 15px;
            font-size: 24px;
        }

        .icon-blue {
            color: #6736d9;
            background: #eee7ff;
        }

        .icon-purple {
            color: #7040df;
            background: #f0e9ff;
        }

        .icon-orange {
            color: #c56b13;
            background: #fff0df;
        }

        .summary-label {
            margin-bottom: 5px;
            color: var(--muted);
            font-size: 12px;
            font-weight: 600;
        }

        .summary-value {
            font-size: 24px;
            font-weight: 800;
            color: #2c1854;
            line-height: 1.3;
            overflow-wrap: anywhere;
        }

        /* PAYMENT TABLE CARD */

        .table-card {
            overflow: hidden;
            border: 1px solid #e8defb;
            border-radius: 17px;
            background: white;
            box-shadow: 0 10px 30px rgba(67, 36, 125, .07);
        }

        .table-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            padding: 22px 24px;
            color: white;
            background: linear-gradient(110deg, #2b1453, #6030c9, #7545ef);
        }

        .table-title {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .table-title-icon {
            width: 45px;
            height: 45px;
            display: grid;
            place-items: center;
            border-radius: 13px;
            background: rgba(255, 255, 255, .16);
            font-size: 22px;
        }

        .table-title h2 {
            margin: 0 0 4px;
            font-size: 18px;
            font-weight: 800;
        }

        .table-title p {
            margin: 0;
            font-size: 12px;
            opacity: .85;
        }

        .record-count {
            padding: 8px 12px;
            border: 1px solid rgba(255, 255, 255, .3);
            border-radius: 25px;
            background: rgba(255, 255, 255, .12);
            font-size: 12px;
            font-weight: 700;
        }

        /* TOOLBAR */

        .table-toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 13px;
            padding: 20px 24px;
            border-bottom: 1px solid var(--border);
        }

        .search-box {
            display: flex;
            width: min(100%, 410px);
        }

        .search-box .input-group-text {
            color: #7043d4;
            background: #faf8ff;
            border-color: #e1d8f7;
        }

        .search-box input {
            min-height: 43px;
            border-color: #e1d8f7;
            font-size: 13px;
        }

        .search-box input:focus {
            border-color: #8055ed;
            box-shadow: 0 0 0 .18rem rgba(112, 64, 223, .12);
        }

        /* TABLE */

        .table-responsive {
            width: 100%;
        }

        .payment-table {
            width: 100%;
            margin: 0;
            white-space: nowrap;
            vertical-align: middle;
        }

        .payment-table thead th {
            padding: 16px 20px;
            border-bottom: 1px solid #e9e0fa;
            color: #665582;
            background: #f8f5ff;
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: .5px;
        }

        .payment-table tbody td {
            padding: 17px 20px;
            border-bottom: 1px solid #f0eafb;
            color: #493b63;
            font-size: 13px;
        }

        .payment-table tbody tr:hover {
            background: #faf7ff;
        }

        .payment-table tbody tr:last-child td {
            border-bottom: none;
        }

        .id-badge {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 8px;
            color: #6033c5;
            background: #eee7ff;
            font-weight: 800;
        }

        .invoice-badge {
            color: #7440d9;
            background: #f1eaff;
        }

        .amount-text {
            color: #168050;
            font-weight: 800;
        }

        .mode-badge {
            display: inline-flex;
            align-items: center;
            padding: 6px 10px;
            border-radius: 20px;
            color: #654b91;
            background: #f1ebfc;
            font-size: 11px;
            font-weight: 700;
        }

        .empty-cell {
            padding: 40px 20px !important;
            text-align: center;
            color: var(--muted) !important;
            white-space: normal;
        }

        .empty-cell i {
            display: block;
            margin-bottom: 10px;
            font-size: 30px;
            color: #a58bd8;
        }

        /* FOOTER */

        .table-footer {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
            padding: 15px 24px;
            border-top: 1px solid var(--border);
            color: var(--muted);
            font-size: 12px;
        }

        .page-footer {
            padding-top: 25px;
            color: #9588ad;
            text-align: center;
            font-size: 12px;
        }

        @media (max-width: 900px) {
            .summary-grid {
                grid-template-columns: 1fr;
                gap: 12px;
            }

            .summary-card {
                padding: 17px;
            }

            .page-container {
                padding: 25px 16px;
            }
        }

        @media (max-width: 520px) {
            .page-heading h1 {
                font-size: 24px;
            }

            .table-card-header,
            .table-toolbar {
                padding: 17px;
            }

            .search-box {
                width: 100%;
            }

            .summary-value {
                font-size: 22px;
            }
        }
    </style>
</head>

<body>

<header class="topbar">
    <div class="brand">
        <div class="brand-icon">
            <i class="bi bi-tools"></i>
        </div>

        <div>
            <h2 class="brand-title">TOOL ROOM</h2>
            <p class="brand-subtitle">MANAGEMENT SYSTEM</p>
        </div>
    </div>

    <div class="admin-label">
        <span class="admin-avatar">
            <i class="bi bi-person-fill"></i>
        </span>
        Admin
    </div>
</header>

<main class="page-container">

    <section class="page-heading">
        <div>
            <h1>Payment History</h1>
            <p>View and search payment transactions recorded in the system.</p>
        </div>

        <a href="javascript:history.back()" class="btn-back">
            <i class="bi bi-arrow-left"></i>
            Back to Dashboard
        </a>
    </section>

    <!-- SUMMARY CARDS -->

    <section class="summary-grid">

        <div class="summary-card">
            <div class="summary-icon icon-blue">
                <i class="bi bi-receipt"></i>
            </div>

            <div>
                <div class="summary-label">Total Payments</div>
                <div class="summary-value" id="totalPayments">0</div>
            </div>
        </div>

        <div class="summary-card">
            <div class="summary-icon icon-purple">
                <i class="bi bi-currency-rupee"></i>
            </div>

            <div>
                <div class="summary-label">Recorded Amount</div>
                <div class="summary-value" id="totalRevenue">₹ 0.00</div>
            </div>
        </div>

        <div class="summary-card">
            <div class="summary-icon icon-orange">
                <i class="bi bi-clock-history"></i>
            </div>

            <div>
                <div class="summary-label">Latest Payment ID</div>
                <div class="summary-value" id="latestPayment">—</div>
            </div>
        </div>

    </section>

    <!-- PAYMENT TABLE -->

    <section class="table-card">

        <div class="table-card-header">
            <div class="table-title">
                <div class="table-title-icon">
                    <i class="bi bi-credit-card-2-front"></i>
                </div>

                <div>
                    <h2>Payment Records</h2>
                    <p>Payment transaction history</p>
                </div>
            </div>

            <div class="record-count" id="recordCount">0 records</div>
        </div>

        <div class="table-toolbar">

            <div class="input-group search-box">
                <span class="input-group-text">
                    <i class="bi bi-search"></i>
                </span>

                <input type="search"
                       id="searchPaymentId"
                       class="form-control"
                       placeholder="Search Payment ID or Invoice ID"
                       aria-label="Search payments">
            </div>

            <button type="button"
                    id="refreshPayments"
                    class="btn-refresh">
                <i class="bi bi-arrow-clockwise"></i>
                Refresh
            </button>

        </div>

        <div id="paymentMessage"
             class="alert d-none mx-4 mt-3"
             role="status"
             aria-live="polite"></div>

        <div class="table-responsive">
            <table class="table payment-table">

                <thead>
                    <tr>
                        <th>Payment ID</th>
                        <th>Invoice ID</th>
                        <th>Paid Amount</th>
                        <th>Payment Date</th>
                        <th>Payment Mode</th>
                    </tr>
                </thead>

                <tbody id="paymentTableBody">
                    <tr>
                        <td colspan="5" class="empty-cell">
                            <i class="bi bi-arrow-repeat"></i>
                            Loading payment records...
                        </td>
                    </tr>
                </tbody>

            </table>
        </div>

        <div class="table-footer">
            <span id="showingRecords">Showing 0 records</span>
            <span>Smart Tool Room · Payment Management</span>
        </div>

    </section>

    <footer class="page-footer">
        © Smart Tool Room &amp; Production Management System
    </footer>

</main>

<script src="${pageContext.request.contextPath}/js/ViewPayment.js?v=3"></script>

</body>
</html>