<%@ page language="java" contentType="text/html; charset=UTF-8"

       pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Orders | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">

<style>

:root {

       --primary: #6525c5;

       --primary-dark: #4c159b;

       --primary-light: #f2eaff;

       --text: #24213b;

       --muted: #85839a;

       --border: #ece9f4;

       --bg: #f7f6fc;

}

* {

       box-sizing: border-box;

}

body {

       margin: 0;

       background: var(--bg);

       color: var(--text);

       font-family: "Segoe UI", Arial, sans-serif;

}

.sidebar {

       position: fixed;

       inset: 0 auto 0 0;

       width: 240px;

       background: linear-gradient(180deg, #4e18a0, #7029d5 65%, #812ee2);

       color: #fff;

       padding: 24px 15px;

       display: flex;

       flex-direction: column;

       z-index: 100;

}

.brand {

       text-align: center;

       padding: 4px 0 25px;

       border-bottom: 1px solid rgba(255,255,255,.17);

       margin-bottom: 22px;

}

.brand-icon {

       width: 55px;

       height: 55px;

       margin: 0 auto 12px;

       border-radius: 17px;

       display: grid;

       place-items: center;

       background: rgba(255,255,255,.16);

       font-size: 23px;

}

.brand h5 {

       font-weight: 700;

       font-size: 17px;

       margin: 0 0 4px;

}

.brand small {

       font-size: 10px;

       letter-spacing: .6px;

       opacity: .75;

}

.nav-menu {

       list-style: none;

       margin: 0;

       padding: 0;

}

.nav-menu li {

       margin-bottom: 8px;

}

.nav-menu a,

.logout-link {

       display: flex;

       align-items: center;

       gap: 13px;

       padding: 13px 14px;

       border-radius: 11px;

       color: #f4edff;

       text-decoration: none;

       font-size: 13px;

       transition: .2s ease;

}

.nav-menu a i,

.logout-link i {

       width: 20px;

       text-align: center;

       font-size: 15px;

}

.nav-menu a_:hover_ {

       color: #fff;

       background: rgba(255,255,255,.14);

}

.nav-menu a_.active_ {

       color: var(--primary-dark);

       background: #fff;

       font-weight: 700;

       box-shadow: 0 5px 15px rgba(35,0,90,.12);

}

.sidebar-bottom {

       margin-top: auto;

}

.logout-link {

       background: rgba(255,255,255,.10);

       border: 1px solid rgba(255,255,255,.08);

}

.logout-link:hover {

       background: #e9435e;

       color: #fff;

}

.main {

       margin-left: 240px;

       min-height: 100vh;

}

.topbar {

       height: 76px;

       background: #fff;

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

       color: var(--primary);

       background: var(--primary-light);

       border-radius: 13px;

       font-size: 18px;

}

.topbar h4 {

       font-size: 19px;

       font-weight: 750;

       margin: 0;

}

.breadcrumb-text {

       font-size: 11px;

       color: var(--muted);

       margin-top: 3px;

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

       font-size: 17px;

}

.user-text strong {

       display: block;

       font-size: 12px;

}

.user-text small {

       display: block;

       color: var(--muted);

       font-size: 10px;

}

.page-content {

       padding: 26px 30px 35px;

}

.hero {

       position: relative;

       overflow: hidden;

       min-height: 130px;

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

       position: relative;

       z-index: 2;

}

.hero-icon {

       width: 68px;

       height: 68px;

       border-radius: 50%;

       display: grid;

       place-items: center;

       color: #fff;

       background: linear-gradient(135deg, #5b20bd, #812ee1);

       border: 9px solid rgba(255,255,255,.28);

       font-size: 21px;

       box-sizing: content-box;

}

.hero h1 {

       font-size: 26px;

       font-weight: 750;

       color: #371078;

       margin: 0 0 5px;

}

.hero p {

       font-size: 13px;

       color: #64577e;

       margin: 0;

}

.hero-art {

       display: flex;

       align-items: center;

       gap: 13px;

       color: #5421ad;

       padding-right: 25px;

       position: relative;

       z-index: 2;

}

.hero-art i {

       font-size: 52px;

       filter: drop-shadow(0 7px 7px rgba(73,20,150,.14));

}

.hero-art span {

       font-size: 12px;

       line-height: 1.7;

}

.summary-card {

       height: 100%;

       min-height: 103px;

       padding: 17px;

       border: 1px solid rgba(90,50,150,.05);

       border-radius: 14px;

       background: #fff;

       box-shadow: 0 5px 17px rgba(35,20,70,.05);

       display: flex;

       align-items: center;

       gap: 13px;

}

.summary-icon {

       width: 48px;

       height: 48px;

       flex: 0 0 48px;

       border-radius: 14px;

       display: grid;

       place-items: center;

       font-size: 19px;

}

.purple { background: #f0e5ff; color: #7124cf; }

.blue { background: #e2f0ff; color: #1976d2; }

.green { background: #e1f8ec; color: #15964d; }

.orange { background: #fff0df; color: #e87512; }

.summary-number {

       font-size: 23px;

       font-weight: 750;

       line-height: 1.2;

       color: #29243b;

}

.summary-label {

       color: #77758a;

       font-size: 12px;

       margin-top: 4px;

}

.toolbar {

       display: flex;

       flex-wrap: wrap;

       gap: 10px;

       align-items: center;

       padding: 15px;

       margin: 22px 0 0;

       background: #fff;

       border-radius: 14px 14px 0 0;

       border-bottom: 1px solid #f0edf6;

}

.search-box {

       flex: 1 1 230px;

       position: relative;

}

.search-box i {

       position: absolute;

       left: 13px;

       top: 50%;

       transform: translateY(-50%);

       color: #77758b;

}

.search-box input {

       padding-left: 38px;

}

.toolbar _.form-control_,

.toolbar .form-select {

       min-height: 42px;

       border-color: #e5e1ed;

       border-radius: 9px;

       font-size: 12px;

       box-shadow: none;

}

.toolbar _.form-control:focus_,

.toolbar _.form-select:focus_,

.order-form .form-control:focus {

       border-color: #8c54df;

       box-shadow: 0 0 0 3px rgba(113,36,207,.10);

}

.btn-purple {

       color: white;

       background: linear-gradient(135deg, #6423c4, #792bd9);

       border: 0;

       border-radius: 9px;

       padding: 11px 16px;

       font-size: 12px;

       font-weight: 600;

       transition: .2s;

}

.btn-purple:hover {

       color: #fff;

       background: linear-gradient(135deg, #4d159f, #6423c4);

       transform: translateY(-1px);

}

.btn-light-purple {

       color: #6423c4;

       background: #f0e7ff;

       border: 1px solid #e6d8ff;

       border-radius: 9px;

       padding: 10px 15px;

       font-size: 12px;

       font-weight: 600;

}

.btn-light-purple:hover {

       color: #4d159f;

       background: #e7d7ff;

}

.table-card {

       background: #fff;

       border-radius: 0 0 14px 14px;

       padding: 0 15px 12px;

       box-shadow: 0 5px 17px rgba(35,20,70,.05);

}

.table-responsive {

       overflow-x: auto;

}

.orders-table {

       width: 100%;

       min-width: 850px;

       border-collapse: separate;

       border-spacing: 0;

}

.orders-table thead th {

       padding: 14px 12px;

       background: linear-gradient(100deg, #6020bd, #7626d2);

       color: white;

       font-size: 11px;

       font-weight: 650;

       white-space: nowrap;

}

.orders-table thead th_:first-child_ {

       border-radius: 9px 0 0 0;

}

.orders-table thead th_:last-child_ {

       border-radius: 0 9px 0 0;

}

.orders-table tbody td {

       padding: 14px 12px;

       border-bottom: 1px solid #f0eef5;

       font-size: 11px;

       color: #454154;

       vertical-align: middle;

       white-space: nowrap;

}

.orders-table tbody tr_:hover_ {

       background: #fbf9ff;

}

.job-id {

       font-weight: 700;

       color: #5920b5 !important;

}

.status-badge {

       display: inline-block;

       padding: 6px 10px;

       border-radius: 7px;

       font-size: 10px;

       font-weight: 750;

       text-transform: uppercase;

}

.status-pending {

       background: #fff0d9;

       color: #d66a08;

}

.status-progress {

       background: #e4f1ff;

       color: #1266bd;

}

.status-completed {

       background: #dcf7e8;

       color: #16834a;

}

.status-other {

       background: #f0eef4;

       color: #666174;

}

.action-btn {

       width: 31px;

       height: 31px;

       border: 0;

       border-radius: 8px;

       margin-right: 3px;

       background: #f4f2f8;

       color: #5d24b6;

}

.action-btn:hover {

       background: #e9ddff;

}

.table-footer {

       display: flex;

       justify-content: space-between;

       align-items: center;

       gap: 12px;

       padding: 14px 5px 3px;

       color: #77758a;

       font-size: 11px;

}

.pagination-area {

       display: flex;

       align-items: center;

       gap: 6px;

}

.pagination-area button {

       border: 1px solid #e9e5f0;

       background: white;

       color: #5d24b6;

       min-width: 30px;

       height: 30px;

       border-radius: 7px;

       font-size: 11px;

}

.pagination-area button_.current_ {

       color: white;

       background: #6b24c8;

       border-color: #6b24c8;

}

.pagination-area button_:disabled_ {

       opacity: .4;

       cursor: not-allowed;

}

.alert-area {

       display: none;

       padding: 11px 14px;

       margin-bottom: 15px;

       border-radius: 9px;

       font-size: 12px;

}

.empty-state {

       padding: 35px 15px !important;

       text-align: center;

       color: #858197 !important;

}

.empty-state i {

       display: block;

       font-size: 27px;

       color: #b8a1dd;

       margin-bottom: 10px;

}

.modal-content {

       border: 0;

       border-radius: 16px;

       overflow: hidden;

       box-shadow: 0 20px 60px rgba(35,10,70,.18);

}

.modal-header {

       padding: 20px 23px;

       border-bottom: 1px solid #f0edf6;

}

.modal-title {

       font-size: 18px;

       font-weight: 750;

       color: #381078;

}

.modal-subtitle {

       font-size: 11px;

       color: #858197;

       margin-top: 4px;

}

.modal-body {

       padding: 22px 23px;

}

.order-form label {

       font-size: 12px;

       font-weight: 650;

       color: #403a50;

       margin-bottom: 7px;

}

.order-form .form-control {

       min-height: 43px;

       border: 1px solid #e5e1ed;

       border-radius: 9px;

       font-size: 12px;

}

.order-form textarea_.form-control_ {

       min-height: 90px;

       resize: vertical;

}

.required {

       color: #e34b5d;

}

.form-hint {

       display: block;

       margin-top: 5px;

       color: #89859b;

       font-size: 10px;

}

.upload-box {

       border: 1.5px dashed #b998ed;

       background: #faf7ff;

       border-radius: 11px;

       padding: 16px;

       text-align: center;

}

.upload-box i {

       font-size: 23px;

       color: #7124cf;

       margin-bottom: 8px;

}

.upload-box label {

       cursor: pointer;

       color: #6423c4;

       margin: 0;

}

.modal-footer {

       padding: 15px 23px 20px;

       border-top: 0;

}

@media (max-width: 1000px) {

       .sidebar { width: 210px; }

       .main { margin-left: 210px; }

       .page-content { padding: 22px 20px; }

       .topbar { padding: 0 20px; }

}

@media (max-width: 768px) {

       .sidebar {

           position: relative;

           width: 100%;

           height: auto;

           padding: 15px;

       }

       .brand {

           display: flex;

           align-items: center;

           gap: 12px;

           text-align: left;

           padding: 0 0 12px;

           margin-bottom: 12px;

       }

       .brand-icon { margin: 0; width: 42px; height: 42px; }

       .nav-menu {

           display: flex;

           flex-wrap: wrap;

           gap: 5px;

       }

       .nav-menu li { margin: 0; }

       .nav-menu a { padding: 9px 11px; }

       .sidebar-bottom { margin-top: 10px; }

       .logout-link { width: fit-content; }

       .main { margin-left: 0; }

       .topbar { height: auto; min-height: 70px; }

       .page-content { padding: 15px; }

       .hero-art { display: none; }

}

@media (max-width: 480px) {

       .user-text { display: none; }

       .hero { padding: 20px 16px; }

       .hero-icon { width: 45px; height: 45px; font-size: 17px; }

       .hero h1 { font-size: 21px; }

       .toolbar { padding: 12px; }

       .toolbar > * { width: 100%; }

       .toolbar .search-box { flex-basis: 100%; }

       .toolbar button { justify-content: center; }

       .table-footer { align-items: flex-start; flex-direction: column; }

}

</style>

</head>

<body>

<!-- SIDEBAR -->

<aside class="sidebar">

       <div class="brand">

           <div class="brand-icon"><i class="fa-solid fa-user"></i></div>

           <div>

               <h5>Customer Portal</h5>

               <small>SMART TOOL ROOM</small>

           </div>

       </div>

       <ul class="nav-menu">

           <li>

               <a href="CustomerDashboard.jsp">

                   <i class="fa-solid fa-house"></i> Dashboard

               </a>

           </li>

           <li>

               <a href="CustomerOrder.jsp" class="active">

                   <i class="fa-solid fa-box"></i> My Orders

               </a>

           </li>

           <li>

               <a href="CustomerJobStatus.jsp">

                   <i class="fa-solid fa-chart-line"></i> Job Status

               </a>

           </li>

           <li>

               <a href="CustomerInvoice.jsp">

                   <i class="fa-solid fa-file-invoice"></i> My Invoices

               </a>

           </li>

           <li>

               <a href="CustomerPayment.jsp">

                   <i class="fa-solid fa-credit-card"></i> Payments

               </a>

           </li>

           <li>

               <a href="CustomerProfile.jsp">

                   <i class="fa-solid fa-circle-user"></i> My Profile

               </a>

           </li>

       </ul>

       <div class="sidebar-bottom">

           <a href="#" class="logout-link" id="logoutLink">

               <i class="fa-solid fa-right-from-bracket"></i> Logout

           </a>

       </div>

</aside>

<!-- MAIN -->

<main class="main">

       <!-- TOP BAR -->

       <header class="topbar">

           <div class="topbar-left">

               <div class="top-icon"><i class="fa-solid fa-bag-shopping"></i></div>

               <div>

                   <h4>My Orders</h4>

                   <div class="breadcrumb-text">Home &nbsp;›&nbsp; My Orders</div>

               </div>

           </div>

           <div class="user-area">

               <div class="user-avatar"><i class="fa-solid fa-user"></i></div>

               <div class="user-text">

                   <strong id="headerCustomerName">Loading...</strong>

                   <small>Customer Account</small>

               </div>

           </div>

       </header>

       <section class="page-content">

           <div id="alertArea" class="alert-area"></div>

           <!-- HERO -->

           <section class="hero">

               <div class="hero-content">

                   <div class="hero-icon"><i class="fa-solid fa-bag-shopping"></i></div>

                   <div>

                       <h1>My Orders</h1>

                       <p>View your production orders and their current status</p>

                   </div>

               </div>

               <div class="hero-art">

                   <i class="fa-solid fa-box-open"></i>

                   <span>Track<br>Manage<br>Stay Updated</span>

               </div>

           </section>

           <!-- SUMMARY -->

           <section class="row g-3">

               <div class="col-xl-3 col-md-6">

                   <div class="summary-card">

                       <div class="summary-icon purple">

                           <i class="fa-solid fa-cube"></i>

                       </div>

                       <div>

                           <div class="summary-number" id="totalOrders">—</div>

                           <div class="summary-label">Total Orders</div>

                       </div>

                   </div>

               </div>

               <div class="col-xl-3 col-md-6">

                   <div class="summary-card">

                       <div class="summary-icon blue">

                           <i class="fa-solid fa-gears"></i>

                       </div>

                       <div>

                           <div class="summary-number" id="activeJobs">—</div>

                           <div class="summary-label">Active Jobs</div>

                       </div>

                   </div>

               </div>

               <div class="col-xl-3 col-md-6">

                   <div class="summary-card">

                       <div class="summary-icon green">

                           <i class="fa-solid fa-circle-check"></i>

                       </div>

                       <div>

                           <div class="summary-number" id="completedJobs">—</div>

                           <div class="summary-label">Completed</div>

                       </div>

                   </div>

               </div>

               <div class="col-xl-3 col-md-6">

                   <div class="summary-card">

                       <div class="summary-icon orange">

                           <i class="fa-solid fa-clock"></i>

                       </div>

                       <div>

                           <div class="summary-number" id="pendingJobs">—</div>

                           <div class="summary-label">Pending</div>

                       </div>

                   </div>

               </div>

           </section>

           <!-- SEARCH AND ACTIONS -->

           <section class="toolbar">

               <div class="search-box">

                   <i class="fa-solid fa-magnifying-glass"></i>

                   <input type="text" id="searchInput" class="form-control"

                       placeholder="Search by job name, job ID or status...">

               </div>

               <select id="statusFilter" class="form-select" style="width:125px;">

                   <option value="">All Status</option>

                   <option value="pending">Pending</option>

                   <option value="in progress">In Progress</option>

                   <option value="completed">Completed</option>

               </select>

            <div class="date-filter">
                <small class="filter-label">From Date</small>
                <input type="date" id="fromDate" class="form-control" aria-label="From date">
            </div>

            <div class="date-filter">
                <small class="filter-label">To Date</small>
                <input type="date" id="toDate" class="form-control" aria-label="To date">
            </div>

               <button type="button" class="btn btn-light-purple" id="searchBtn">

                   <i class="fa-solid fa-magnifying-glass me-1"></i> Search

               </button>

               <button type="button" class="btn btn-light-purple" id="resetBtn">

                   <i class="fa-solid fa-rotate-left me-1"></i> Reset

               </button>

               <button type="button" class="btn btn-purple"

                   data-bs-toggle="modal" data-bs-target="#placeOrderModal">

                   <i class="fa-solid fa-plus me-2"></i> Place New Order

               </button>

           </section>

           <!-- ORDERS TABLE -->

           <section class="table-card">

               <div class="table-responsive">

                   <table class="orders-table">

                       <thead>

                           <tr>

                               <th>Job ID</th>

                               <th>Job Name</th>

                               <th>Quantity</th>

                               <th>Order Date</th>

                               <th>Start Date</th>

                               <th>Complete Date</th>

                               <th>Status</th>

                           </tr>

                       </thead>

                       <tbody id="ordersTableBody">

                           <tr>

                               <td colspan="7" class="empty-state">

                                   <i class="fa-solid fa-spinner fa-spin"></i>

                                   Loading orders...

                               </td>

                           </tr>

                       </tbody>

                   </table>

               </div>

               <div class="table-footer">

                   <span id="tableCount">Loading orders...</span>

                   <div class="pagination-area">

                       <button type="button" id="prevPage" disabled>

                           <i class="fa-solid fa-chevron-left"></i>

                       </button>

                       <button type="button" id="currentPage" class="current">1</button>

                       <button type="button" id="nextPage" disabled>

                           <i class="fa-solid fa-chevron-right"></i>

                       </button>

                   </div>

               </div>

           </section>

       </section>

</main>

<!-- PLACE ORDER MODAL -->

<div class="modal fade" id="placeOrderModal" tabindex="-1"

       aria-labelledby="placeOrderTitle" aria-hidden="true">

       <div class="modal-dialog modal-dialog-centered">

           <div class="modal-content">

               <div class="modal-header">

                   <div>

                       <h5 class="modal-title" id="placeOrderTitle">

                           <i class="fa-solid fa-bag-shopping me-2"></i>

                           Place New Order

                       </h5>

                       <div class="modal-subtitle">

                           Fill in the details to place a new production order

                       </div>

                   </div>

                   <button type="button" class="btn-close"

                       data-bs-dismiss="modal" aria-label="Close"></button>

               </div>

               <form id="placeOrderForm" class="order-form">

                   <div class="modal-body">

                       <div class="mb-3">

                           <label for="jobName">

                               Job Name <span class="required">*</span>

                           </label>

                           <input type="text" class="form-control" id="jobName"

                               name="job_name" maxlength="100"

                               placeholder="Enter job / part name" required>

                       </div>

                       <div class="mb-3">

                           <label for="quantity">

                               Quantity <span class="required">*</span>

                           </label>

                           <input type="number" class="form-control" id="quantity"

                               name="quantity" min="1" step="1"

                               placeholder="Enter quantity (e.g. 50)" required>

                       </div>

                       <div class="mb-3">

                           <label for="orderDate">

                               Order Date

                           </label>

                           <input type="date" class="form-control" id="orderDate"

                               name="order_date" readonly>

                           <small class="form-hint">

                               Order date is set automatically.

                           </small>

                       </div>

                       <div class="mb-3">

                           <label for="designFile">

                               Design File (Optional)

                           </label>

                           <div class="upload-box">

                               <i class="fa-solid fa-cloud-arrow-up d-block"></i>

                               <label for="designFile">

                                   Choose a file

                               </label>

                               <input type="file" id="designFile"

                                   class="form-control mt-2"

                                   accept=".pdf,.dwg,.jpg,.jpeg,.png">

                               <small class="form-hint" id="fileName">

                                   PDF, DWG, JPG or PNG

                               </small>

                           </div>

                       </div>

                       <div class="mb-2">

                           <label for="additionalRequirements">

                               Additional Requirements (Optional)

                           </label>

                           <textarea class="form-control"

                               id="additionalRequirements"

                               placeholder="Enter any special requirements..."></textarea>

                           <small class="form-hint">

                               Note: Additional requirements and actual file upload

                               need matching backend/database support.

                           </small>

                       </div>

                   </div>

                   <div class="modal-footer">

                       <button type="button" class="btn btn-light-purple"

                           data-bs-dismiss="modal">Cancel</button>

                       <button type="submit" class="btn btn-purple"

                           id="submitOrderBtn">

                           <i class="fa-solid fa-paper-plane me-2"></i>

                           Place Order

                       </button>

                   </div>

               </form>

           </div>

       </div>

</div>

<!-- VIEW ORDER MODAL -->

<div class="modal fade" id="viewOrderModal" tabindex="-1"

       aria-labelledby="viewOrderTitle" aria-hidden="true">

       <div class="modal-dialog modal-dialog-centered">

           <div class="modal-content">

               <div class="modal-header">

                   <h5 class="modal-title" id="viewOrderTitle">Order Details</h5>

                   <button type="button" class="btn-close"

                       data-bs-dismiss="modal" aria-label="Close"></button>

               </div>

               <div class="modal-body" id="viewOrderContent"></div>

           </div>

       </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

"use strict";

const API_BASE_URL = "http://localhost:8082";

let currentCustomer = null;

let allOrders = [];

let filteredOrders = [];

let currentPage = 1;

const pageSize = 5;

const $ = id => document.getElementById(id);

function showAlert(message, type = "danger") {

       const box = $("alertArea");

       box.className = "alert-area alert alert-" + type;

       box.textContent = message;

       box.style.display = "block";

       window.scrollTo({ top: 0, behavior: "smooth" });

}

function hideAlert() {

       $("alertArea").style.display = "none";

}

async function apiGet(url) {

       const response = await fetch(url, {

           method: "GET",

           headers: { "Accept": "application/json" }

       });

       if (!response.ok) {

           throw new Error("GET " + url + " failed: HTTP " + response.status);

       }

       return response.json();

}

function formatDate(value) {

       if (!value) return "—";

       const part = String(value).substring(0, 10);

       const segments = part.split("-");

       if (segments.length !== 3) return part;

       const date = new Date(

           Number(segments[0]),

           Number(segments[1]) - 1,

           Number(segments[2])

       );

       if (Number.isNaN(date.getTime())) return part;

       return date.toLocaleDateString("en-IN", {

           day: "2-digit",

           month: "short",

           year: "numeric"

       });

}

function statusClass(status) {

       const value = String(status || "").trim().toLowerCase();

       if (value === "pending") return "status-pending";

       if (value === "in progress") return "status-progress";

       if (value === "completed") return "status-completed";

       return "status-other";

}

function normalizeStatus(status) {

       return String(status || "")
           .trim()
           .toLowerCase()
           .replace(/[_-]+/g, " ")
           .replace(/\s+/g, " ");

}

function renderSummary() {

       $("totalOrders").textContent = allOrders.length;

       $("activeJobs").textContent = allOrders.filter(job => {

           const status = normalizeStatus(job.status);

           return status === "pending" || status === "in progress";

       }).length;

       $("completedJobs").textContent = allOrders.filter(job =>

           normalizeStatus(job.status) === "completed"

       ).length;

       $("pendingJobs").textContent = allOrders.filter(job =>

           normalizeStatus(job.status) === "pending"

       ).length;

}

function makeCell(value, className) {

       const td = document.createElement("td");

       td.textContent = value === null || value === undefined || value === ""

           ? "—" : value;

       if (className) td.className = className;

       return td;

}

function renderTable() {

       const tbody = $("ordersTableBody");

       tbody.innerHTML = "";

       const total = filteredOrders.length;

       const totalPages = Math.max(1, Math.ceil(total / pageSize));

       if (currentPage > totalPages) currentPage = totalPages;

       const startIndex = (currentPage - 1) * pageSize;

       const visibleOrders = filteredOrders.slice(

           startIndex, startIndex + pageSize

       );

       if (visibleOrders.length === 0) {

           const row = document.createElement("tr");

           const cell = document.createElement("td");

           cell.colSpan = 7;

           cell.className = "empty-state";

           const icon = document.createElement("i");

           icon.className = "fa-solid fa-box-open";

           const text = document.createElement("span");

           text.textContent = allOrders.length === 0

               ? "You have not placed any orders yet."

               : "No orders found for the selected filters.";

           cell.appendChild(icon);

           cell.appendChild(text);

           row.appendChild(cell);

           tbody.appendChild(row);

       } else {

           visibleOrders.forEach(job => {

               const row = document.createElement("tr");

               row.appendChild(makeCell("JOB" + job.job_id, "job-id"));

               row.appendChild(makeCell(job.job_name));

               row.appendChild(makeCell(job.quantity));

               row.appendChild(makeCell(formatDate(job.order_date)));

               row.appendChild(makeCell(formatDate(job.start_date)));

               row.appendChild(makeCell(formatDate(job.complete_date)));

               const statusCell = document.createElement("td");

               const badge = document.createElement("span");

               badge.className = "status-badge " + statusClass(job.status);

               badge.textContent = job.status || "Unknown";

               statusCell.appendChild(badge);

               row.appendChild(statusCell);

               tbody.appendChild(row);

           });

       }

       $("tableCount").textContent = total === 0

           ? "Showing 0 orders"

           : "Showing " + (startIndex + 1) + " to " +

             Math.min(startIndex + pageSize, total) +

             " of " + total + " orders";

       $("currentPage").textContent = currentPage;

       $("prevPage").disabled = currentPage <= 1;

       $("nextPage").disabled = currentPage >= totalPages;

}

function applyFilters() {

       const search = $("searchInput").value.trim().toLowerCase();
       const status = normalizeStatus($("statusFilter").value);
       const fromDate = $("fromDate").value;
       const toDate = $("toDate").value;

       if (fromDate && toDate && fromDate > toDate) {
           showAlert("From Date cannot be later than To Date.", "warning");
           return;
       }

       hideAlert();

       filteredOrders = allOrders.filter(function (job) {

           const jobId = String(job.job_id || "").toLowerCase();
           const jobName = String(job.job_name || "").toLowerCase();
           const jobStatus = normalizeStatus(job.status);
           const orderDate = String(job.order_date || "").substring(0, 10);

           const matchesSearch =
               !search ||
               jobId.includes(search) ||
               ("job" + jobId).includes(search) ||
               jobName.includes(search) ||
               jobStatus.includes(search);

           const matchesStatus = !status || jobStatus === status;
           const matchesFrom = !fromDate || (orderDate && orderDate >= fromDate);
           const matchesTo = !toDate || (orderDate && orderDate <= toDate);

           return matchesSearch && matchesStatus && matchesFrom && matchesTo;
       });

       currentPage = 1;
       renderTable();

}

function resetFilters() {

       $("searchInput").value = "";
       $("statusFilter").value = "";
       $("fromDate").value = "";
       $("toDate").value = "";
       $("fromDate").removeAttribute("max");
       $("toDate").removeAttribute("min");

       hideAlert();
       currentPage = 1;
       filteredOrders = [...allOrders];
       renderTable();

}

async function loadOrders() {

       if (!currentCustomer || !currentCustomer.customer_id) {

           throw new Error("Customer information is not available.");

       }

       const customerId = currentCustomer.customer_id;

       const result = await apiGet(

           API_BASE_URL + "/joborder/customer/" + encodeURIComponent(customerId)

       );

       if (!Array.isArray(result)) {

           throw new Error("Orders API response is not a JSON array.");

       }

       allOrders = result;

       renderSummary();

       applyFilters();

}

async function loadCustomer() {

       const userId = sessionStorage.getItem("customerUserId");

       if (!userId) {

           showAlert("Customer login session was not found. Please login again.");

           return;

       }

       try {

           currentCustomer = await apiGet(

               API_BASE_URL + "/customer/user/" + encodeURIComponent(userId)

           );

           if (!currentCustomer || !currentCustomer.customer_id) {

               throw new Error("Customer ID not found in API response.");

           }

           const customerName = currentCustomer.name || "Customer";

           $("headerCustomerName").textContent = customerName;

           await loadOrders();

       } catch (error) {

           console.error("Loading customer orders failed:", error);

           showAlert(

               "Orders load hot nahi aahet. Backend running aahe ka, " +

               "API URL, CORS ani customer session check kar."

           );

           $("ordersTableBody").innerHTML = `

               <tr>

                   <td colspan="7" class="empty-state">

                       Could not load orders. Please refresh the page.

                   </td>

               </tr>`;

           $("tableCount").textContent = "Orders could not be loaded";

       }

}

function showOrderDetails(jobId) {

       const job = allOrders.find(item => String(item.job_id) === String(jobId));

       if (!job) return;

       const content = $("viewOrderContent");

       content.innerHTML = "";

       const details = [

           ["Job ID", "JOB" + job.job_id],

           ["Job Name", job.job_name],

           ["Quantity", job.quantity],

           ["Order Date", formatDate(job.order_date)],

           ["Start Date", formatDate(job.start_date)],

           ["Complete Date", formatDate(job.complete_date)],

           ["Status", job.status]

       ];

       details.forEach(([label, value]) => {

           const row = document.createElement("div");

           row.className = "d-flex justify-content-between gap-3 py-2 border-bottom";

           const key = document.createElement("span");

           key.className = "text-secondary small";

           key.textContent = label;

           const val = document.createElement("strong");

           val.className = "small text-end";

           val.textContent = value === null || value === undefined || value === ""

               ? "—" : value;

           row.appendChild(key);

           row.appendChild(val);

           content.appendChild(row);

       });

       bootstrap.Modal.getOrCreateInstance($("viewOrderModal")).show();

}

function getLocalDateString() {

       const now = new Date();

       const year = now.getFullYear();

       const month = String(now.getMonth() + 1).padStart(2, "0");

       const day = String(now.getDate()).padStart(2, "0");

       return year + "-" + month + "-" + day;

}

function resetOrderForm() {

       $("placeOrderForm").reset();

       $("orderDate").value = getLocalDateString();

       $("fileName").textContent = "PDF, DWG, JPG or PNG";

}

async function submitNewOrder(event) {

       event.preventDefault();

       hideAlert();

       if (!currentCustomer || !currentCustomer.customer_id) {

           showAlert("Customer details not loaded. Please refresh the page.");

           return;

       }

       const jobName = $("jobName").value.trim();

       const quantity = Number($("quantity").value);

       const selectedFile = $("designFile").files[0];

       if (!jobName) {

           showAlert("Please enter Job Name.");

           return;

       }

       if (!Number.isInteger(quantity) || quantity <= 0) {

           showAlert("Please enter a valid quantity greater than zero.");

           return;

       }

       if (selectedFile && selectedFile.size > 5 * 1024 * 1024) {

           showAlert("Design file size must be 5 MB or less.");

           return;

       }

       /*

        * Current job_order schema includes design_file VARCHAR(255).

        * This request sends the selected filename only, not file bytes.

        * Real file storage requires a multipart upload endpoint in backend.

        */

       const payload = {

           customer_id: Number(currentCustomer.customer_id),

           machine_id: null,

           worker_id: null,

           job_name: jobName,

           quantity: quantity,

           design_file: selectedFile ? selectedFile.name : null,

           order_date: $("orderDate").value,

           start_date: null,

           complete_date: null,

           status: "PENDING"

       };

       const submitButton = $("submitOrderBtn");

       submitButton.disabled = true;

       submitButton.innerHTML =

           '<i class="fa-solid fa-spinner fa-spin me-2"></i>Submitting...';

       try {

           const response = await fetch(API_BASE_URL + "/joborder/add", {

               method: "POST",

               headers: {

                   "Content-Type": "application/json",

                   "Accept": "application/json"

               },

               body: JSON.stringify(payload)

           });

           if (!response.ok) {

               const errorText = await response.text();

               throw new Error(

                   "Order API failed: HTTP " + response.status +

                   (errorText ? " - " + errorText : "")

               );

           }

           bootstrap.Modal.getOrCreateInstance($("placeOrderModal")).hide();

           resetOrderForm();

           showAlert("Your order was submitted successfully.", "success");

           await loadOrders();

       } catch (error) {

           console.error("Place order failed:", error);

           showAlert(

               "Order save zala nahi. Backend POST /joborder/add API " +

               "customer_id, machine_id, worker_id ani JSON fields accept " +

               "karte ka te check kar. Details: " + error.message

           );

       } finally {

           submitButton.disabled = false;

           submitButton.innerHTML =

               '<i class="fa-solid fa-paper-plane me-2"></i>Place Order';

       }

}

async function logout() {

       try {
           await fetch(API_BASE_URL + "/auth/logout", { method: "POST" });
       } catch (error) {
           console.error("Logout Error:", error);
       } finally {
           sessionStorage.clear();
           window.location.href = "CustomerLogin.jsp";
       }

}

document.addEventListener("DOMContentLoaded", function () {

       $("orderDate").value = getLocalDateString();

       $("searchBtn").addEventListener("click", applyFilters);
       $("resetBtn").addEventListener("click", resetFilters);

       $("searchInput").addEventListener("input", applyFilters);

       $("statusFilter").addEventListener("change", applyFilters);

       $("fromDate").addEventListener("change", function () {
           $("toDate").min = this.value || "";
           applyFilters();
       });

       $("toDate").addEventListener("change", function () {
           $("fromDate").max = this.value || "";
           applyFilters();
       });

       $("prevPage").addEventListener("click", function () {

           if (currentPage > 1) {

               currentPage--;

               renderTable();

           }

       });

       $("nextPage").addEventListener("click", function () {

           const totalPages = Math.max(1, Math.ceil(filteredOrders.length / pageSize));

           if (currentPage < totalPages) {

               currentPage++;

               renderTable();

           }

       });

       $("placeOrderForm").addEventListener("submit", submitNewOrder);

       $("designFile").addEventListener("change", function () {

           const file = this.files && this.files[0];

           $("fileName").textContent = file

               ? file.name

               : "PDF, DWG, JPG or PNG";

       });

       $("logoutLink").addEventListener("click", function (event) {
           event.preventDefault();
           logout();
       });

       loadCustomer();

});

</script>

</body>

</html>