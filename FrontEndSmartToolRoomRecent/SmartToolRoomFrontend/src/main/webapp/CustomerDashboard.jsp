<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Dashboard | Smart Tool Room</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">
<style>
:root {
	--blue: #0866e8;
	--blue-light: #2995ff;
	--navy: #073b91;
	--purple: #6420c8;
	--bg: #f3f6fc;
	--text: #182747;
	--muted: #7c8baa;
	--border: #e7ecf5
}

* {
	box-sizing: border-box
}

body {
	margin: 0;
	background: var(--bg);
	font-family: "Segoe UI", Arial, sans-serif;
	color: var(--text)
}

.sidebar {
	position: fixed;
	inset: 0 auto 0 0;
	z-index: 100;
	width: 238px;
	padding: 23px 14px;
	display: flex;
	flex-direction: column;
	color: #fff;
	background: linear-gradient(180deg, #083f9b, #0756c9 65%, #06347f);
	overflow-y: auto
}

.brand {
	display: flex;
	align-items: center;
	gap: 11px;
	padding: 2px 8px 23px;
	border-bottom: 1px solid rgba(255, 255, 255, .2)
}

.brand-icon {
	width: 43px;
	height: 43px;
	display: grid;
	place-items: center;
	border-radius: 13px;
	background: rgba(255, 255, 255, .17);
	font-size: 22px;
	flex-shrink: 0
}

.brand-title {
	font-size: 15px;
	font-weight: 900
}

.brand-subtitle {
	margin-top: 3px;
	color: #d6e7ff;
	font-size: 10px;
	letter-spacing: .3px
}

.customer-badge {
	display: flex;
	align-items: center;
	gap: 11px;
	padding: 21px 8px;
	border-bottom: 1px solid rgba(255, 255, 255, .17);
	overflow-wrap: anywhere
}

.avatar {
	width: 44px;
	height: 44px;
	flex-shrink: 0;
	display: grid;
	place-items: center;
	border-radius: 50%;
	color: var(--blue);
	background: #fff;
	font-size: 21px
}

.customer-name {
	font-weight: 800;
	font-size: 13px
}

.customer-role {
	margin-top: 4px;
	font-size: 11px;
	color: #d6e7ff
}

.menu-label {
	margin: 22px 10px 9px;
	color: #c0d9ff;
	font-size: 10px;
	font-weight: 800;
	letter-spacing: 1.1px
}

.nav-link-custom {
	width: 100%;
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 12px 13px;
	margin-bottom: 5px;
	border: 0;
	border-radius: 10px;
	background: transparent;
	color: #e7f1ff;
	text-decoration: none;
	text-align: left;
	font-size: 13px;
	font-weight: 650;
	cursor: pointer;
	transition: .2s
}

.nav-link-custom i {
	width: 19px;
	text-align: center;
	font-size: 16px
}

.nav-link-custom:hover, .nav-link-custom.active {
	color: #fff;
	background: linear-gradient(105deg, #2589ff, #6f4eff);
	box-shadow: 0 5px 14px rgba(0, 0, 0, .13)
}

.sidebar-bottom {
	margin-top: auto;
	padding: 19px 9px 0;
	color: #d6e7ff;
	border-top: 1px solid rgba(255, 255, 255, .18);
	font-size: 10px;
	line-height: 1.8
}

.main {
	min-height: 100vh;
	margin-left: 238px
}

.topbar {
	min-height: 76px;
	padding: 14px 27px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 15px;
	background: #fff;
	border-bottom: 1px solid var(--border)
}

.page-title {
	margin: 0;
	font-size: 22px;
	font-weight: 900
}

.page-subtitle {
	margin-top: 5px;
	color: var(--muted);
	font-size: 12px
}

.topbar-right {
	display: flex;
	align-items: center;
	gap: 12px
}

.date-chip {
	padding: 10px 13px;
	border: 1px solid var(--border);
	border-radius: 10px;
	color: #456087;
	background: #f9fbff;
	font-size: 11px;
	white-space: nowrap
}

.refresh-btn {
	width: 41px;
	height: 41px;
	border: 0;
	border-radius: 11px;
	color: #fff;
	background: linear-gradient(120deg, var(--blue), var(--blue-light));
	font-size: 17px;
	cursor: pointer
}

.refresh-btn:hover {
	filter: brightness(.93)
}

.refresh-btn:disabled {
	opacity: .6;
	cursor: wait
}

.content {
	padding: 25px 27px 32px
}

.hero {
	position: relative;
	overflow: hidden;
	padding: 27px 30px;
	margin-bottom: 23px;
	border-radius: 18px;
	color: #fff;
	background: radial-gradient(circle at 90% 10%, rgba(255, 255, 255, .20),
		transparent 22%),
		linear-gradient(110deg, #073b91, #0866e8 65%, #2995ff);
	box-shadow: 0 10px 24px rgba(8, 102, 232, .14)
}

.hero:after {
	content: "";
	position: absolute;
	width: 210px;
	height: 210px;
	right: 30px;
	top: -100px;
	border: 28px solid rgba(255, 255, 255, .10);
	border-radius: 50%;
	pointer-events: none
}

.hero-kicker {
	margin-bottom: 7px;
	color: #d8eaff;
	font-size: 12px;
	font-weight: 700
}

.hero h2 {
	margin: 0 0 9px;
	font-size: clamp(24px, 3vw, 32px);
	font-weight: 900;
	overflow-wrap: anywhere
}

.hero p {
	margin: 0;
	max-width: 620px;
	color: #eaf4ff;
	font-size: 13px;
	line-height: 1.7
}

.hero-icon {
	position: absolute;
	right: 48px;
	bottom: 25px;
	font-size: 65px;
	color: rgba(255, 255, 255, .27)
}

#message {
	display: none;
	margin-bottom: 19px;
	padding: 13px 15px;
	border-radius: 10px;
	font-size: 13px;
	overflow-wrap: anywhere;
	line-height: 1.6
}

#message.error {
	display: block;
	color: #a32135;
	background: #fff0f1;
	border: 1px solid #ffd1d5
}

#message.success {
	display: block;
	color: #17603d;
	background: #edfaf2;
	border: 1px solid #c9ecd6
}

#message.info {
	display: block;
	color: #174e9e;
	background: #edf5ff;
	border: 1px solid #cbdfff
}

.stats-grid {
	display: grid;
	grid-template-columns: repeat(4, minmax(0, 1fr));
	gap: 16px;
	margin-bottom: 22px
}

.stat-card {
	min-width: 0;
	padding: 20px;
	background: #fff;
	border: 1px solid #edf0f7;
	border-radius: 15px;
	box-shadow: 0 4px 13px rgba(27, 49, 93, .035);
	transition: .2s
}

.stat-card:hover {
	transform: translateY(-3px);
	box-shadow: 0 12px 25px rgba(27, 49, 93, .09)
}

.stat-icon {
	width: 43px;
	height: 43px;
	display: grid;
	place-items: center;
	margin-bottom: 16px;
	border-radius: 12px;
	font-size: 19px
}

.stat-blue {
	background: #e3efff;
	color: #0767ed
}

.stat-orange {
	background: #fff0db;
	color: #e98009
}

.stat-green {
	background: #dcfae9;
	color: #12965b
}

.stat-purple {
	background: #eee5ff;
	color: #6c32d7
}

.stat-label {
	color: var(--muted);
	font-size: 12px
}

.stat-value {
	margin-top: 6px;
	color: #162545;
	font-size: 28px;
	font-weight: 900;
	line-height: 1.1
}

.stat-foot {
	margin-top: 10px;
	color: #92a0b8;
	font-size: 10px
}

.panel {
	min-width: 0;
	margin-bottom: 22px;
	border: 1px solid #e9edf5;
	border-radius: 15px;
	background: #fff;
	box-shadow: 0 4px 13px rgba(27, 49, 93, .035)
}

.panel-header {
	padding: 17px 20px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 10px;
	border-bottom: 1px solid #edf0f6
}

.panel-heading {
	margin: 0;
	font-size: 15px;
	font-weight: 850
}

.panel-heading i {
	margin-right: 8px;
	color: var(--blue)
}

.panel-body {
	padding: 19px
}

.text-button {
	padding: 8px 11px;
	border: 1px solid #d7e6ff;
	border-radius: 8px;
	color: var(--blue);
	background: #f4f8ff;
	font-size: 11px;
	font-weight: 800;
	cursor: pointer
}

.text-button:hover {
	color: #fff;
	background: var(--blue)
}

.search-wrap {
	width: 100%;
	max-width: 290px;
	display: flex;
	align-items: center;
	gap: 9px;
	padding: 9px 12px;
	border: 1px solid #dfe7f4;
	border-radius: 9px;
	background: #fff;
	color: #7185a5
}

.search-wrap input {
	width: 100%;
	min-width: 0;
	border: 0;
	outline: none;
	background: transparent;
	color: var(--text);
	font-size: 12px
}

.table-responsive {
	overflow-x: auto
}

.orders-table {
	width: 100%;
	min-width: 680px;
	margin-bottom: 0;
	border-collapse: separate;
	border-spacing: 0
}

.orders-table thead th {
	padding: 13px 12px;
	color: #607392;
	background: #f5f8fe;
	border-bottom: 1px solid #e7edf7;
	font-size: 11px;
	font-weight: 800;
	white-space: nowrap
}

.orders-table tbody td {
	padding: 14px 12px;
	border-bottom: 1px solid #edf0f6;
	color: #30415f;
	font-size: 12px;
	vertical-align: middle
}

.orders-table tbody tr:last-child td {
	border-bottom: 0
}

.orders-table tbody tr:hover {
	background: #f8fbff
}

.job-id {
	font-weight: 850;
	color: var(--blue);
	white-space: nowrap
}

.status-badge {
	display: inline-block;
	padding: 6px 10px;
	border-radius: 20px;
	font-size: 10px;
	font-weight: 850;
	white-space: nowrap
}

.status-pending {
	color: #a76505;
	background: #fff2d6
}

.status-active {
	color: #075ac7;
	background: #e4f0ff
}

.status-completed {
	color: #0a8651;
	background: #dcf8e9
}

.status-other {
	color: #6f42c1;
	background: #f0e8ff
}

.empty-row {
	text-align: center;
	padding: 30px !important;
	color: #8491aa !important
}

.orders-note {
	margin-top: 12px;
	color: #8794ad;
	font-size: 11px
}

.filter-select {
	min-width: 145px;
	padding: 8px 11px;
	color: #526582;
	background: #fff;
	border: 1px solid #dfe7f4;
	border-radius: 9px;
	font-size: 11px;
	outline: none
}

.quick-grid {
	display: grid;
	grid-template-columns: repeat(4, minmax(0, 1fr));
	gap: 13px
}

.quick-card {
	width: 100%;
	padding: 15px;
	display: flex;
	align-items: center;
	gap: 12px;
	text-align: left;
	color: #263956;
	background: #fff;
	border: 1px solid #e6ecf7;
	border-radius: 12px;
	cursor: pointer;
	transition: .2s
}

.quick-card:hover {
	border-color: #9bc5ff;
	background: #f7faff;
	transform: translateY(-2px)
}

.quick-icon {
	width: 39px;
	height: 39px;
	flex-shrink: 0;
	display: grid;
	place-items: center;
	border-radius: 11px;
	color: var(--blue);
	background: #e8f1ff;
	font-size: 17px
}

.quick-title {
	font-size: 12px;
	font-weight: 850
}

.quick-desc {
	margin-top: 3px;
	color: var(--muted);
	font-size: 10px
}

.profile-grid {
	display: grid;
	grid-template-columns: repeat(2, minmax(0, 1fr));
	gap: 14px
}

.profile-item {
	min-width: 0;
	padding: 15px;
	border: 1px solid #e9eef8;
	border-radius: 11px;
	background: #fbfcff
}

.profile-label {
	margin-bottom: 7px;
	color: var(--muted);
	font-size: 11px
}

.profile-value {
	color: #20304d;
	font-size: 13px;
	font-weight: 800;
	overflow-wrap: anywhere
}

.hidden {
	display: none !important
}

.page-footer {
	text-align: center;
	padding: 8px 0 15px;
	color: #98a3b7;
	font-size: 10px
}

@media ( max-width :1150px) {
	.sidebar {
		width: 205px
	}
	.main {
		margin-left: 205px
	}
	.content {
		padding: 20px
	}
	.stats-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr))
	}
	.quick-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr))
	}
}

@media ( max-width :700px) {
	.sidebar {
		position: relative;
		width: 100%;
		min-height: auto;
		padding: 12px
	}
	.brand {
		padding-bottom: 13px
	}
	.customer-badge, .menu-label, .sidebar-bottom {
		display: none
	}
	.sidebar nav {
		display: flex;
		flex-wrap: wrap;
		gap: 4px;
		margin-top: 10px
	}
	.nav-link-custom {
		width: auto;
		padding: 10px;
		margin-bottom: 0;
		font-size: 11px
	}
	.nav-link-custom i {
		width: auto
	}
	.main {
		margin-left: 0
	}
	.topbar {
		padding: 16px
	}
	.content {
		padding: 15px
	}
	.hero {
		padding: 23px
	}
	.hero-icon {
		right: 18px;
		bottom: 22px;
		font-size: 38px
	}
	.stats-grid {
		gap: 11px
	}
	.stat-card {
		padding: 15px
	}
	.stat-value {
		font-size: 24px
	}
	.panel-header {
		align-items: flex-start;
		flex-wrap: wrap
	}
}

@media ( max-width :420px) {
	.stats-grid {
		grid-template-columns: 1fr 1fr
	}
	.quick-grid, .profile-grid {
		grid-template-columns: 1fr
	}
	.date-chip {
		display: none
	}
	.topbar-right {
		gap: 7px
	}
	.search-wrap {
		max-width: 100%
	}
}
</style>
</head>
<body>
	<aside class="sidebar">
		<div class="brand">
			<div class="brand-icon">
				<i class="bi bi-gear-wide-connected"></i>
			</div>
			<div>
				<div class="brand-title">SMART TOOL ROOM</div>
				<div class="brand-subtitle">PRODUCTION MANAGEMENT</div>
			</div>
		</div>
		<div class="customer-badge">
			<div class="avatar">
				<i class="bi bi-person-fill"></i>
			</div>
			<div>
				<div class="customer-name" id="sideCustomerName">Loading...</div>
				<div class="customer-role">Customer Account</div>
			</div>
		</div>
		<div class="menu-label">MAIN MENU</div>
		<nav>
			<button type="button" class="nav-link-custom active"
				id="navDashboard" onclick="showDashboard()">
				<i class="bi bi-grid-1x2-fill"></i> Dashboard
			</button>
			<button type="button" class="nav-link-custom" id="navOrders"
				onclick="viewAllOrders()">
				<i class="bi bi-bag-check-fill"></i> My Orders
			</button>
			<button type="button" class="nav-link-custom" id="navStatus"
				onclick="viewAllJobStatuses()">
				<i class="bi bi-list-check"></i> Job Status
			</button>
			<button type="button" class="nav-link-custom" id="navInvoices"
				onclick="showInvoices()">
				<i class="bi bi-receipt"></i> Invoices
			</button>
			<button type="button" class="nav-link-custom" id="navPayments"
				onclick="showPayments()">
				<i class="bi bi-credit-card-fill"></i> Payments
			</button>
			<button type="button" class="nav-link-custom" id="navProfile"
				onclick="showProfile()">
				<i class="bi bi-person-vcard-fill"></i> My Profile
			</button>
		</nav>
		<div class="menu-label">ACCOUNT</div>
		<button type="button" class="nav-link-custom" id="logoutButton"
			onclick="logoutCustomer()">
			<i class="bi bi-box-arrow-left"></i> Logout
		</button>
		<div class="sidebar-bottom">
			<i class="bi bi-shield-check"></i> Secure Customer Portal<br>Smart
			Tool Room Management System
		</div>
	</aside>
	<main class="main">
		<header class="topbar">
			<div>
				<h1 class="page-title">Customer Dashboard</h1>
				<div class="page-subtitle" id="welcomeText">Loading your order
					overview...</div>
			</div>
			<div class="topbar-right">
				<div class="date-chip">
					<i class="bi bi-calendar3"></i> <span id="currentDate"></span>
				</div>
				<button type="button" class="refresh-btn" id="refreshButton"
					onclick="refreshCurrentView()" title="Refresh">
					<i class="bi bi-arrow-clockwise"></i>
				</button>
			</div>
		</header>
		<div class="content">
			<section class="hero">
				<div class="hero-kicker">
					<i class="bi bi-stars"></i> CUSTOMER PORTAL
				</div>
				<h2 id="heroWelcome">Welcome back!</h2>
				<p>Track your production orders, check job progress and stay
					updated with your Smart Tool Room activities.</p>
				<i class="bi bi-gear-wide-connected hero-icon"></i>
			</section>
			<div id="message" role="alert"></div>

			<!-- DASHBOARD / ORDERS / JOB STATUS -->
			<section id="dashboardView">
				<div class="stats-grid">
					<div class="stat-card">
						<div class="stat-icon stat-blue">
							<i class="bi bi-bag-check-fill"></i>
						</div>
						<div class="stat-label">Total Orders</div>
						<div class="stat-value" id="totalOrders">—</div>
						<div class="stat-foot">Your production orders</div>
					</div>
					<div class="stat-card">
						<div class="stat-icon stat-orange">
							<i class="bi bi-gear-fill"></i>
						</div>
						<div class="stat-label">Active Jobs</div>
						<div class="stat-value" id="activeJobs">—</div>
						<div class="stat-foot">Currently in progress</div>
					</div>
					<div class="stat-card">
						<div class="stat-icon stat-green">
							<i class="bi bi-check-circle-fill"></i>
						</div>
						<div class="stat-label">Completed Jobs</div>
						<div class="stat-value" id="completedJobs">—</div>
						<div class="stat-foot">Completed / delivered</div>
					</div>
					<div class="stat-card">
						<div class="stat-icon stat-purple">
							<i class="bi bi-hourglass-split"></i>
						</div>
						<div class="stat-label">Pending / Assigned</div>
						<div class="stat-value" id="pendingJobs">—</div>
						<div class="stat-foot">Waiting to start</div>
					</div>
				</div>
				<section class="panel" id="ordersPanel">
					<div class="panel-header">
						<h3 class="panel-heading">
							<i class="bi bi-clock-history"></i><span id="ordersHeading">My
								Production Orders</span>
						</h3>
						<div
							style="display: flex; flex-wrap: wrap; gap: 8px; align-items: center">
							<div class="search-wrap">
								<i class="bi bi-search"></i><input type="search"
									id="searchInput" placeholder="Search job ID or job name..."
									oninput="renderOrders()">
							</div>
							<select id="statusFilter" class="filter-select"
								onchange="onStatusFilterChange()"><option value="all"
									selected>All statuses</option>
								<option value="pending">Pending / Assigned</option>
								<option value="active">In Progress</option>
								<option value="completed">Completed / Delivered</option>
								<option value="other">Other statuses</option></select>
							<button type="button" class="text-button" id="viewAllButton"
								onclick="toggleOrderView()">
								View All <i class="bi bi-arrow-right"></i>
							</button>
						</div>
					</div>
					<div class="panel-body">
						<div class="table-responsive">
							<table class="orders-table">
								<thead>
									<tr>
										<th>JOB ID</th>
										<th>JOB NAME</th>
										<th>QUANTITY</th>
										<th>ORDER DATE</th>
										<th>STATUS</th>
									</tr>
								</thead>
								<tbody id="ordersTable">
									<tr>
										<td colspan="5" class="empty-row">Loading your orders...</td>
									</tr>
								</tbody>
							</table>
						</div>
						<div class="orders-note" id="ordersNote">Loading orders...</div>
					</div>
				</section>
				<section class="panel">
					<div class="panel-header">
						<h3 class="panel-heading">
							<i class="bi bi-lightning-charge-fill"></i>Quick Access
						</h3>
					</div>
					<div class="panel-body">
						<div class="quick-grid">
							<button class="quick-card" type="button"
								onclick="viewAllOrders()">
								<span class="quick-icon"><i class="bi bi-bag-fill"></i></span><span><span
									class="quick-title">My Orders</span><span
									class="quick-desc d-block">View all production orders</span></span>
							</button>
							<button class="quick-card" type="button"
								onclick="viewAllJobStatuses()">
								<span class="quick-icon"><i class="bi bi-list-check"></i></span><span><span
									class="quick-title">Track Job Status</span><span
									class="quick-desc d-block">See current job status</span></span>
							</button>
							<button class="quick-card" type="button" onclick="showInvoices()">
								<span class="quick-icon"><i class="bi bi-receipt-cutoff"></i></span><span><span
									class="quick-title">View Invoices</span><span
									class="quick-desc d-block">View billed amounts and dues</span></span>
							</button>
							<button class="quick-card" type="button" onclick="showPayments()">
								<span class="quick-icon"><i
									class="bi bi-credit-card-fill"></i></span><span><span
									class="quick-title">Payment History</span><span
									class="quick-desc d-block">View recorded payments</span></span>
							</button>
						</div>
					</div>
				</section>
			</section>

			<!-- INVOICE VIEW: SEPARATE TOP-LEVEL SECTION -->
			<section id="invoiceView" class="panel hidden">
				<div class="panel-header">
					<h3 class="panel-heading">
						<i class="bi bi-receipt"></i>My Invoices
					</h3>
					<button type="button" class="text-button" onclick="showDashboard()">
						<i class="bi bi-arrow-left"></i> Dashboard
					</button>
				</div>
				<div class="panel-body">
					<div class="table-responsive">
						<table class="orders-table">
							<thead>
								<tr>
									<th>INVOICE ID</th>
									<th>JOB ID</th>
									<th>JOB NAME</th>
									<th>TOTAL AMOUNT</th>
									<th>PAID</th>
									<th>DUE</th>
									<th>STATUS</th>
								</tr>
							</thead>
							<tbody id="invoicesTable">
								<tr>
									<td colspan="7" class="empty-row">Click Invoices to load
										your invoices.</td>
								</tr>
							</tbody>
						</table>
					</div>
					<div class="orders-note" id="invoicesNote"></div>
				</div>
			</section>

			<!-- PAYMENT VIEW: SEPARATE TOP-LEVEL SECTION -->
			<section id="paymentView" class="panel hidden">
				<div class="panel-header">
					<h3 class="panel-heading">
						<i class="bi bi-credit-card"></i>My Payment History
					</h3>
					<button type="button" class="text-button" onclick="showDashboard()">
						<i class="bi bi-arrow-left"></i> Dashboard
					</button>
				</div>
				<div class="panel-body">
					<div class="table-responsive">
						<table class="orders-table">
							<thead>
								<tr>
									<th>PAYMENT ID</th>
									<th>INVOICE ID</th>
									<th>JOB ID</th>
									<th>JOB NAME</th>
									<th>PAYMENT AMOUNT</th>
								</tr>
							</thead>
							<tbody id="paymentsTable">
								<tr>
									<td colspan="5" class="empty-row">Click Payments to load
										your payment history.</td>
								</tr>
							</tbody>
						</table>
					</div>
					<div class="orders-note" id="paymentsNote"></div>
				</div>
			</section>

			<!-- PROFILE VIEW: SEPARATE TOP-LEVEL SECTION -->
			<section id="profileView" class="panel hidden">
				<div class="panel-header">
					<h3 class="panel-heading">
						<i class="bi bi-person-vcard-fill"></i>My Customer Profile
					</h3>
					<button type="button" class="text-button" onclick="showDashboard()">
						<i class="bi bi-arrow-left"></i> Dashboard
					</button>
				</div>
				<div class="panel-body">
					<div class="profile-grid">
						<div class="profile-item">
							<div class="profile-label">Customer ID</div>
							<div class="profile-value" id="profileCustomerId">—</div>
						</div>
						<div class="profile-item">
							<div class="profile-label">User ID</div>
							<div class="profile-value" id="profileUserId">—</div>
						</div>
						<div class="profile-item">
							<div class="profile-label">Full Name</div>
							<div class="profile-value" id="profileName">—</div>
						</div>
						<div class="profile-item">
							<div class="profile-label">Username</div>
							<div class="profile-value" id="profileUsername">—</div>
						</div>
						<div class="profile-item">
							<div class="profile-label">Mobile Number</div>
							<div class="profile-value" id="profileMobile">—</div>
						</div>
						<div class="profile-item">
							<div class="profile-label">Email Address</div>
							<div class="profile-value" id="profileEmail">—</div>
						</div>
						<div class="profile-item">
							<div class="profile-label">Role</div>
							<div class="profile-value">CUSTOMER</div>
						</div>
					</div>
				</div>
			</section>
			<div class="page-footer">© 2026 Smart Tool Room &amp;
				Production Management System</div>
		</div>
	</main>

	<script>
"use strict";
const API_BASE = "http://localhost:8082";
const DASHBOARD_API = API_BASE + "/customer/dashboard";
const INVOICES_API = API_BASE + "/customer/invoices";
const PAYMENTS_API = API_BASE + "/customer/payments";
const LOGOUT_API = API_BASE + "/user/logout";

let allOrders = [];
let customerData = {};
let showAllOrders = false;
let currentView = "dashboard";

document.getElementById("currentDate").textContent = new Date().toLocaleDateString("en-IN", {day:"2-digit", month:"short", year:"numeric"});

function showMessage(text, type) {
    const box = document.getElementById("message");
    box.textContent = text;
    box.className = type || "info";
    box.style.display = "block";
}
function clearMessage() {
    const box = document.getElementById("message");
    box.textContent = "";
    box.className = "";
    box.style.display = "none";
}
function setText(id, value, fallback = "—") {
    const el = document.getElementById(id);
    if (el) el.textContent = value !== null && value !== undefined && String(value).trim() !== "" ? String(value) : fallback;
}
function setActiveNav(activeId) {
    document.querySelectorAll(".nav-link-custom").forEach(el => el.classList.remove("active"));
    const el = document.getElementById(activeId);
    if (el) el.classList.add("active");
}
function getOrderStatus(order) {
    return order.status ?? order.job_status ?? order.jobStatus ?? order.job_status_name ?? "";
}
function normalizeStatus(status) {
    return String(status || "").trim().toLowerCase().replace(/[_-]+/g, " ").replace(/\s*\/\s*/g, " / ").replace(/\s+/g, " ");
}
function getStatusCategory(status) {
    const s = normalizeStatus(status);
    if (["pending", "assigned", "pending / assigned", "pending assigned", "waiting", "not started"].includes(s)) return "pending";
    if (["in progress", "inprogress", "processing", "working", "started", "under process"].includes(s)) return "active";
    if (["completed", "complete", "done", "finished", "delivered"].includes(s)) return "completed";
    return "other";
}
function statusBadge(status) {
    const cat = getStatusCategory(status);
    const el = document.createElement("span");
    el.className = "status-badge " + (cat === "pending" ? "status-pending" : cat === "active" ? "status-active" : cat === "completed" ? "status-completed" : "status-other");
    el.textContent = status ? String(status).replace(/_/g, " ") : "Not specified";
    return el;
}
function formatDate(value) {
    if (!value) return "—";
    const s = String(value);
    if (/^\d{4}-\d{2}-\d{2}/.test(s)) {
        const p = s.substring(0, 10).split("-");
        return p[2] + "/" + p[1] + "/" + p[0];
    }
    const d = new Date(value);
    return Number.isNaN(d.getTime()) ? s : d.toLocaleDateString("en-IN");
}
function formatMoney(value) {
    const n = Number(value);
    return Number.isFinite(n) ? n.toLocaleString("en-IN", {style:"currency", currency:"INR"}) : "₹0.00";
}

async function parseJsonResponse(response) {
    const text = await response.text();
    if (!text.trim()) return {};
    try { return JSON.parse(text); }
    catch (e) { throw new Error("Backend response was not valid JSON. Check the API endpoint and Spring Boot logs."); }
}

async function loadDashboard() {
    clearMessage();
    const refresh = document.getElementById("refreshButton");
    refresh.disabled = true;
    try {
        const response = await fetch(DASHBOARD_API, {method:"GET", credentials:"include", cache:"no-store", headers:{"Accept":"application/json"}});
        const data = await parseJsonResponse(response);
        if (response.status === 401 || response.status === 403) {
            showMessage("Customer session not found. Please login again.", "error");
            setTimeout(() => window.location.replace("CustomerLogin.jsp"), 900);
            return;
        }
        if (!response.ok || data.success === false) throw new Error(data.message || ("Dashboard API failed with HTTP " + response.status));
        customerData = data.customer || data.profile || {};
        allOrders = Array.isArray(data.orders) ? data.orders : (Array.isArray(data.jobs) ? data.jobs : []);
        updateCustomerProfile();
        updateStatistics();
        renderOrders();
        const name = customerData.name || customerData.customer_name || customerData.customerName || customerData.username || data.customer_name || data.customerName || "Customer";
        setText("sideCustomerName", name);
        setText("welcomeText", "Welcome back, " + name + "! Here is your order overview.");
        setText("heroWelcome", "Welcome back, " + name + "!");
        if (!response.ok) throw new Error("Unable to load Customer Dashboard.");
    } catch (error) {
        console.error("Customer dashboard error:", error);
        showMessage(error.message + " Check /customer/dashboard and customer login session.", "error");
        document.getElementById("ordersTable").replaceChildren();
        appendEmptyRow(document.getElementById("ordersTable"), 5, "Could not load orders. Please refresh or sign in again.");
        setText("ordersNote", "Dashboard API could not load the customer orders.");
    } finally {
        refresh.disabled = false;
    }
}
function updateCustomerProfile() {
    const name = customerData.name || customerData.customer_name || customerData.customerName || customerData.username || "Customer";
    setText("sideCustomerName", name);
    setText("profileCustomerId", customerData.customer_id ?? customerData.customerId);
    setText("profileUserId", customerData.user_id ?? customerData.userId);
    setText("profileName", name);
    setText("profileUsername", customerData.username ?? customerData.userName);
    setText("profileMobile", customerData.mobile ?? customerData.phone);
    setText("profileEmail", customerData.email);
}
function updateStatistics() {
    const cats = allOrders.map(o => getStatusCategory(getOrderStatus(o)));
    setText("totalOrders", allOrders.length, "0");
    setText("activeJobs", cats.filter(s => s === "active").length, "0");
    setText("completedJobs", cats.filter(s => s === "completed").length, "0");
    setText("pendingJobs", cats.filter(s => s === "pending").length, "0");
}
function appendEmptyRow(tbody, cols, text) {
    const tr = document.createElement("tr");
    const td = document.createElement("td");
    td.colSpan = cols;
    td.className = "empty-row";
    td.textContent = text;
    tr.appendChild(td);
    tbody.appendChild(tr);
}
function appendCell(row, value, className) {
    const td = document.createElement("td");
    td.textContent = value === null || value === undefined || value === "" ? "—" : String(value);
    if (className) td.className = className;
    row.appendChild(td);
    return td;
}
function renderOrders() {
    const tbody = document.getElementById("ordersTable");
    if (!tbody) return;
    const filter = document.getElementById("statusFilter").value;
    const search = document.getElementById("searchInput").value.trim().toLowerCase();
    tbody.replaceChildren();
    const filtered = allOrders.filter(order => {
        const cat = getStatusCategory(getOrderStatus(order));
        const id = String(order.job_id ?? order.jobId ?? "");
        const name = String(order.job_name ?? order.jobName ?? order.part_name ?? order.partName ?? "");
        const status = normalizeStatus(getOrderStatus(order));
        const statusMatch = filter === "all" || cat === filter;
        const searchMatch = !search || id.toLowerCase().includes(search) || ("job-" + id).toLowerCase().includes(search) || name.toLowerCase().includes(search) || status.includes(search);
        return statusMatch && searchMatch;
    });
    const shown = showAllOrders ? filtered : filtered.slice(0, 8);
    if (!shown.length) {
        appendEmptyRow(tbody, 5, allOrders.length === 0 ? "No production orders were returned for your customer account." : "No orders match this filter. Choose All statuses to see every job status.");
    } else {
        shown.forEach(order => {
            const tr = document.createElement("tr");
            const id = order.job_id ?? order.jobId;
            const name = order.job_name ?? order.jobName ?? order.part_name ?? order.partName ?? "Unnamed job";
            appendCell(tr, id === null || id === undefined ? "—" : "JOB-" + id, "job-id");
            appendCell(tr, name);
            appendCell(tr, order.quantity ?? order.qty ?? "—");
            appendCell(tr, formatDate(order.order_date ?? order.orderDate ?? order.created_at ?? order.createdAt));
            const statusCell = document.createElement("td");
            statusCell.appendChild(statusBadge(getOrderStatus(order)));
            tr.appendChild(statusCell);
            tbody.appendChild(tr);
        });
    }
    setText("ordersNote", "Showing " + shown.length + " of " + filtered.length + " matching orders, from " + allOrders.length + " total orders.");
    document.getElementById("viewAllButton").innerHTML = showAllOrders ? 'Show Recent <i class="bi bi-arrow-up"></i>' : 'View All <i class="bi bi-arrow-right"></i>';
}
function onStatusFilterChange() {
    showAllOrders = document.getElementById("statusFilter").value !== "all";
    renderOrders();
}
function toggleOrderView() { showAllOrders = !showAllOrders; renderOrders(); }

function showOnlyView(viewId, navId) {
    ["dashboardView", "invoiceView", "paymentView", "profileView"].forEach(id => document.getElementById(id).classList.add("hidden"));
    document.getElementById(viewId).classList.remove("hidden");
    setActiveNav(navId);
    clearMessage();
    window.scrollTo({top:0, behavior:"smooth"});
}
function showDashboard() {
    currentView = "dashboard";
    showOnlyView("dashboardView", "navDashboard");
    document.getElementById("statusFilter").value = "all";
    document.getElementById("searchInput").value = "";
    document.getElementById("ordersHeading").textContent = "My Production Orders";
    showAllOrders = false;
    renderOrders();
}
function viewAllOrders() {
    currentView = "orders";
    showOnlyView("dashboardView", "navOrders");
    document.getElementById("statusFilter").value = "all";
    document.getElementById("searchInput").value = "";
    document.getElementById("ordersHeading").textContent = "All My Orders";
    showAllOrders = true;
    renderOrders();
    document.getElementById("ordersPanel").scrollIntoView({behavior:"smooth", block:"start"});
}
function viewAllJobStatuses() {
    currentView = "status";
    showOnlyView("dashboardView", "navStatus");
    document.getElementById("statusFilter").value = "all";
    document.getElementById("searchInput").value = "";
    document.getElementById("ordersHeading").textContent = "Job Status Tracking — All Jobs";
    showAllOrders = true;
    renderOrders();
    document.getElementById("ordersPanel").scrollIntoView({behavior:"smooth", block:"start"});
}
function showProfile() {
    currentView = "profile";
    showOnlyView("profileView", "navProfile");
}
async function fetchCustomerRecords(url, key) {
    const response = await fetch(url, {method:"GET", credentials:"include", cache:"no-store", headers:{"Accept":"application/json"}});
    const data = await parseJsonResponse(response);
    if (response.status === 401 || response.status === 403) {
        window.location.replace("CustomerLogin.jsp");
        throw new Error("Customer session expired. Please login again.");
    }
    if (!response.ok || data.success === false) throw new Error(data.message || ("Request failed with HTTP " + response.status));
    const rows = data[key];
    if (!Array.isArray(rows)) throw new Error("API did not return a '" + key + "' list. Confirm the backend controller response format.");
    return rows;
}
async function showInvoices() {
    currentView = "invoices";
    showOnlyView("invoiceView", "navInvoices");
    await loadInvoices();
}
async function loadInvoices() {
    const tbody = document.getElementById("invoicesTable");
    tbody.replaceChildren();
    appendEmptyRow(tbody, 7, "Loading invoices...");
    try {
        const invoices = await fetchCustomerRecords(INVOICES_API, "invoices");
        tbody.replaceChildren();
        if (!invoices.length) appendEmptyRow(tbody, 7, "No invoices have been generated for your orders yet.");
        invoices.forEach(inv => {
            const tr = document.createElement("tr");
            appendCell(tr, "INV-" + inv.invoice_id);
            appendCell(tr, "JOB-" + inv.job_id);
            appendCell(tr, inv.job_name);
            appendCell(tr, formatMoney(inv.invoice_amount ?? inv.amount));
            appendCell(tr, formatMoney(inv.amount_paid));
            appendCell(tr, formatMoney(inv.amount_due));
            const td = document.createElement("td");
            td.appendChild(statusBadge(inv.invoice_status || "UNPAID"));
            tr.appendChild(td);
            tbody.appendChild(tr);
        });
        setText("invoicesNote", "Invoices found: " + invoices.length + ". Customer records are filtered by the logged-in account.");
    } catch (error) {
        console.error("Invoice loading error:", error);
        tbody.replaceChildren();
        appendEmptyRow(tbody, 7, error.message);
        setText("invoicesNote", "Check CustomerBillingController and backend logs.");
        showMessage(error.message, "error");
    }
}
async function showPayments() {
    currentView = "payments";
    showOnlyView("paymentView", "navPayments");
    await loadPayments();
}
async function loadPayments() {
    const tbody = document.getElementById("paymentsTable");
    tbody.replaceChildren();
    appendEmptyRow(tbody, 5, "Loading payment history...");
    try {
        const payments = await fetchCustomerRecords(PAYMENTS_API, "payments");
        tbody.replaceChildren();
        if (!payments.length) appendEmptyRow(tbody, 5, "No payment records are available for your invoices yet.");
        payments.forEach(p => {
            const tr = document.createElement("tr");
            appendCell(tr, "PAY-" + p.payment_id);
            appendCell(tr, "INV-" + p.invoice_id);
            appendCell(tr, "JOB-" + p.job_id);
            appendCell(tr, p.job_name);
            appendCell(tr, formatMoney(p.payment_amount ?? p.amount));
            tbody.appendChild(tr);
        });
        setText("paymentsNote", "Payment records found: " + payments.length + ". No payment records are invented; this list shows saved records only.");
    } catch (error) {
        console.error("Payment loading error:", error);
        tbody.replaceChildren();
        appendEmptyRow(tbody, 5, error.message);
        setText("paymentsNote", "Check CustomerBillingController and backend logs.");
        showMessage(error.message, "error");
    }
}
async function refreshCurrentView() {
    if (currentView === "invoices") return loadInvoices();
    if (currentView === "payments") return loadPayments();
    return loadDashboard();
}
async function logoutCustomer() {
    if (!window.confirm("Are you sure you want to logout?")) return;
    const button = document.getElementById("logoutButton");
    button.disabled = true;
    try {
        await fetch(LOGOUT_API, {method:"POST", credentials:"include", headers:{"Accept":"application/json"}});
    } catch (e) {
        console.warn("Logout endpoint could not be reached:", e);
    } finally {
        try { sessionStorage.removeItem("customerUserId"); sessionStorage.removeItem("customerId"); } catch (e) {}
        window.location.replace("CustomerLogin.jsp");
    }
}
document.addEventListener("DOMContentLoaded", loadDashboard);
</script>
</body>
</html>
