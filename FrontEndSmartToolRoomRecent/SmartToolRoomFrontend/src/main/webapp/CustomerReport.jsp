
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Customer Report | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <style>
        :root {
            --purple: #7040df;
            --purple-dark: #32145f;
            --purple-light: #f0eaff;
            --bg: #f6f2ff;
            --text: #291747;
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
            background: linear-gradient(135deg, #f5f0ff, #fbf9ff, #fff7f2);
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
        }

        .brand-title {
            margin: 0;
            font-size: 19px;
            font-weight: 800;
            letter-spacing: .4px;
        }

        .brand-subtitle {
            margin: 2px 0 0;
            font-size: 10px;
            letter-spacing: .8px;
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
            max-width: 1500px;
            margin: 0 auto;
            padding: 32px 28px 45px;
        }

        .page-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 26px;
        }

        .heading-content {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .heading-icon {
            width: 54px;
            height: 54px;
            display: grid;
            place-items: center;
            border-radius: 16px;
            color: #7040df;
            background: #eee7ff;
            font-size: 26px;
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

        .btn-back {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 11px 16px;
            border: 1px solid #e2d6ff;
            border-radius: 10px;
            color: #6031c5;
            background: white;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            transition: .2s;
        }

        .btn-back:hover {
            color: #4a20a9;
            background: #f1eaff;
        }

        /* SUMMARY */

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 26px;
        }

        .summary-card {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 23px;
            border: 1px solid var(--border);
            border-radius: 17px;
            background: white;
            box-shadow: 0 7px 22px rgba(67, 36, 125, .055);
            transition: transform .2s, box-shadow .2s;
        }

        .summary-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 28px rgba(67, 36, 125, .1);
        }

        .summary-icon {
            width: 54px;
            height: 54px;
            display: grid;
            place-items: center;
            flex-shrink: 0;
            border-radius: 15px;
            color: #7040df;
            background: #eee7ff;
            font-size: 25px;
        }

        .summary-label {
            margin-bottom: 6px;
            color: var(--muted);
            font-size: 12px;
            font-weight: 600;
        }

        .summary-value {
            color: #2c1854;
            font-size: 27px;
            font-weight: 800;
        }

        /* TABLE CARD */

        .report-card {
            overflow: hidden;
            border: 1px solid #e8defb;
            border-radius: 17px;
            background: white;
            box-shadow: 0 10px 30px rgba(67, 36, 125, .07);
        }

        .report-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 14px;
            padding: 22px 24px;
            color: white;
            background: linear-gradient(110deg, #2b1453, #6030c9, #7545ef);
        }

        .report-title {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .report-title-icon {
            width: 45px;
            height: 45px;
            display: grid;
            place-items: center;
            border-radius: 13px;
            background: rgba(255, 255, 255, .16);
            font-size: 23px;
        }

        .report-title h2 {
            margin: 0 0 5px;
            font-size: 18px;
            font-weight: 800;
        }

        .report-title p {
            margin: 0;
            font-size: 12px;
            opacity: .85;
        }

        .customer-count {
            padding: 8px 13px;
            border: 1px solid rgba(255,255,255,.3);
            border-radius: 25px;
            background: rgba(255,255,255,.12);
            font-size: 12px;
            font-weight: 700;
        }

        /* TOOLBAR */

        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 14px;
            padding: 20px 24px;
            border-bottom: 1px solid var(--border);
        }

        .search-box {
            display: flex;
            width: min(100%, 430px);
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

        .btn-refresh {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 15px;
            border: none;
            border-radius: 9px;
            color: white;
            background: linear-gradient(105deg, #7946ed, #5125bd);
            font-size: 13px;
            font-weight: 700;
        }

        .btn-refresh:hover {
            color: white;
            background: #4920aa;
        }

        /* CUSTOMER TABLE */

        .table-responsive {
            width: 100%;
        }

        .customer-table {
            width: 100%;
            margin: 0;
            vertical-align: middle;
            white-space: nowrap;
        }

        .customer-table thead th {
            padding: 16px 20px;
            border-bottom: 1px solid #e9e0fa;
            color: #665582;
            background: #f8f5ff;
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: .5px;
        }

        .customer-table tbody td {
            padding: 16px 20px;
            border-bottom: 1px solid #f0eafb;
            color: #493b63;
            font-size: 13px;
        }

        .customer-table tbody tr {
            transition: background .15s;
        }

        .customer-table tbody tr:hover {
            background: #faf7ff;
        }

        .customer-table tbody tr:last-child td {
            border-bottom: none;
        }

        .customer-id {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 8px;
            color: #6033c5;
            background: #eee7ff;
            font-weight: 800;
        }

        .customer-name {
            color: #2d1b4b;
            font-weight: 700;
        }

        .mobile-text {
            color: #4f6077;
        }

        .email-text {
            color: #6544ad;
        }

        .empty-cell {
            padding: 42px 20px !important;
            text-align: center;
            color: var(--muted) !important;
            white-space: normal;
        }

        .empty-cell i {
            display: block;
            margin-bottom: 10px;
            color: #a58bd8;
            font-size: 32px;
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
                padding: 18px;
            }

            .page-container {
                padding: 24px 16px;
            }
        }

        @media (max-width: 520px) {
            .page-heading h1 {
                font-size: 23px;
            }

            .heading-icon {
                width: 46px;
                height: 46px;
            }

            .report-header,
            .toolbar {
                padding: 17px;
            }

            .search-box {
                width: 100%;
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
        <div class="heading-content">
            <div class="heading-icon">
                <i class="bi bi-people-fill"></i>
            </div>

            <div>
                <h1>Customer Report</h1>
                <p>View, search and review customer information.</p>
            </div>
        </div>

        <a href="javascript:history.back()" class="btn-back">
            <i class="bi bi-arrow-left"></i>
            Back to Dashboard
        </a>
    </section>

    <!-- CUSTOMER SUMMARY -->

    <section class="summary-grid">

        <div class="summary-card">
            <div class="summary-icon">
                <i class="bi bi-people-fill"></i>
            </div>

            <div>
                <div class="summary-label">Total Customers</div>
                <div class="summary-value" id="totalCustomers">0</div>
            </div>
        </div>

        <div class="summary-card">
            <div class="summary-icon">
                <i class="bi bi-person-check-fill"></i>
            </div>

            <div>
                <div class="summary-label">Matching Customers</div>
                <div class="summary-value" id="matchingCustomers">0</div>
            </div>
        </div>

        <div class="summary-card">
            <div class="summary-icon">
                <i class="bi bi-person-lines-fill"></i>
            </div>

            <div>
                <div class="summary-label">Report Status</div>
                <div class="summary-value" style="font-size:21px">
                    <span id="reportStatus">Loading...</span>
                </div>
            </div>
        </div>

    </section>

    <!-- CUSTOMER DETAILS -->

    <section class="report-card">

        <div class="report-header">
            <div class="report-title">
                <div class="report-title-icon">
                    <i class="bi bi-card-list"></i>
                </div>

                <div>
                    <h2>Customer Details</h2>
                    <p>Customer directory and contact information</p>
                </div>
            </div>

            <div class="customer-count" id="customerCount">
                0 customers
            </div>
        </div>

        <div class="toolbar">

            <div class="input-group search-box">
                <span class="input-group-text">
                    <i class="bi bi-search"></i>
                </span>

                <input type="search"
                       id="customerSearch"
                       class="form-control"
                       placeholder="Search ID, name, mobile or email"
                       aria-label="Search customers">
            </div>

            <button type="button"
                    class="btn-refresh"
                    id="refreshCustomers">
                <i class="bi bi-arrow-clockwise"></i>
                Refresh
            </button>

        </div>

        <div id="customerMessage"
             class="alert d-none mx-4 mt-3"
             role="status"
             aria-live="polite"></div>

        <div class="table-responsive">
            <table class="table customer-table">

                <thead>
                    <tr>
                        <th>Customer ID</th>
                        <th>Name</th>
                        <th>Mobile</th>
                        <th>Email</th>
                    </tr>
                </thead>

                <tbody id="customerTableBody">
                    <tr>
                        <td colspan="4" class="empty-cell">
                            <i class="bi bi-arrow-repeat"></i>
                            Loading customers...
                        </td>
                    </tr>
                </tbody>

            </table>
        </div>

        <div class="table-footer">
            <span id="showingCustomers">Showing 0 customers</span>
            <span>Smart Tool Room · Customer Management</span>
        </div>

    </section>

    <footer class="page-footer">
        © Smart Tool Room &amp; Production Management System
    </footer>

</main>

<script src="${pageContext.request.contextPath}/js/CustomerReport.js?v=2"></script>

</body>
</html>
