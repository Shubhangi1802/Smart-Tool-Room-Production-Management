<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard | Smart Tool Room</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
:root {
	--navy: #061d43;
	--navy2: #092d62;
	--blue: #0869f7;
	--text: #14264c;
	--muted: #7182a3;
	--line: #e8eef8;
	--bg: #f4f8ff
}

* {
	box-sizing: border-box
}

body {
	margin: 0;
	background: var(--bg);
	font-family: Inter, Arial, sans-serif;
	color: var(--text);
	font-size: 13px
}

a {
	text-decoration: none
}

.sidebar {
	position: fixed;
	inset: 0 auto 0 0;
	width: 260px;
	background: linear-gradient(165deg, #061b3d, #07316b 70%, #04152e);
	color: white;
	z-index: 50;
	overflow-y: auto;
	box-shadow: 5px 0 25px #071f4420
}

.brand {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 25px 17px 31px
}

.brand i {
	font-size: 35px
}

.brand b {
	display: block;
	font-size: 16px;
	letter-spacing: .2px
}

.brand small {
	display: block;
	font-size: 10px;
	color: #b9cee9;
	margin-top: 4px
}

.side-nav {
	padding: 0 11px
}

.side-nav>a, .menu-toggle {
	width: 100%;
	display: flex;
	align-items: center;
	gap: 13px;
	color: #e4efff;
	padding: 14px 13px;
	border-radius: 10px;
	font-size: 12px;
	background: transparent;
	border: 0;
	text-align: left;
	cursor: pointer
}

.side-nav>a:hover, .menu-toggle:hover, .side-nav>a.active {
	background: linear-gradient(100deg, #0864ee, #3299ff);
	color: #fff
}

.side-nav i {
	width: 19px;
	font-size: 16px;
	text-align: center
}

.menu-toggle .chev {
	margin-left: auto;
	width: auto;
	font-size: 10px
}

.submenu {
	padding: 2px 0 8px 36px
}

.submenu a {
	display: block;
	color: #c1d6f4;
	padding: 9px 12px;
	border-left: 1px solid #4e739e;
	font-size: 12px
}

.submenu a:hover {
	color: white;
	background: #ffffff14
}

.side-foot {
	margin: 35px 14px 18px;
	border-top: 1px solid #ffffff24;
	padding-top: 15px;
	color: #a4bfdf;
	font-size: 11px
}

.main {
	margin-left: 260px;
	min-height: 100vh
}

.topbar {
	height: 75px;
	background: #ffffffdf;
	border-bottom: 1px solid var(--line);
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 18px;
	padding: 0 25px;
	position: sticky;
	top: 0;
	z-index: 20;
	backdrop-filter: blur(12px)
}

.search-wrap {
	display: flex;
	align-items: center;
	gap: 12px;
	border: 1px solid #dfe7f3;
	border-radius: 40px;
	background: #fff;
	padding: 11px 18px;
	width: min(520px, 52%);
	color: #4c6892;
	box-shadow: 0 3px 15px #132e5d0b
}

.search-wrap input {
	border: 0;
	outline: 0;
	min-width: 0;
	flex: 1;
	font-size: 12px
}

.top-right {
	display: flex;
	align-items: center;
	gap: 19px
}

.date-chip {
	border: 1px solid #e0e8f3;
	padding: 10px 13px;
	border-radius: 10px;
	background: white;
	font-weight: 600;
	white-space: nowrap
}

.avatar {
	width: 39px;
	height: 39px;
	display: grid;
	place-items: center;
	border-radius: 50%;
	background: linear-gradient(140deg, #0064e8, #7655ed);
	color: white;
	font-weight: 700
}

.admin-label {
	font-weight: 700
}

.admin-label small {
	display: block;
	color: var(--muted);
	font-weight: 400
}

.mobile-toggle {
	display: none;
	border: 0;
	background: #eaf2ff;
	border-radius: 8px;
	padding: 8px 12px;
	color: var(--navy)
}

.content {
	padding: 23px 24px 32px;
	max-width: 1750px;
	margin: auto
}

.hero {
	position: relative;
	overflow: hidden;
	min-height: 150px;
	border-radius: 17px;
	background: linear-gradient(108deg, #fff 0%, #f3f8ff 48%, #164b96 100%);
	padding: 26px 28px;
	margin-bottom: 20px;
	border: 1px solid #e3ecf8;
	display: flex;
	align-items: center;
	box-shadow: 0 8px 26px #18355e0b
}

.hero:after {
	content: "";
	position: absolute;
	right: 0;
	top: 0;
	bottom: 0;
	width: 39%;
	background: linear-gradient(90deg, #f3f8ff 0%, #0b3d7a22 45%, #051d43ab),
		url('https://images.unsplash.com/photo-1565043589221-1a6fd9ae45c7?auto=format&fit=crop&w=1200&q=85')
		center/cover
}

.hero:before {
	content: "";
	position: absolute;
	right: 36%;
	top: -40px;
	height: 260px;
	width: 16px;
	background: #ff9e16;
	transform: rotate(27deg);
	z-index: 1
}

.hero-text {
	position: relative;
	z-index: 2
}

.hero h1 {
	font-size: 30px;
	font-weight: 800;
	margin: 4px 0 8px;
	letter-spacing: -1px
}

.hero p {
	color: #5f7395;
	margin: 0
}

.eyebrow {
	color: #24558f;
	font-size: 12px
}

.hero-pill {
	display: inline-block;
	background: #e4f1ff;
	color: #0664d9;
	padding: 6px 11px;
	border-radius: 20px;
	font-weight: 700;
	margin-left: 12px;
	font-size: 11px
}

.kpis {
	display: grid;
	grid-template-columns: repeat(4, minmax(0, 1fr));
	gap: 15px;
	margin-bottom: 17px
}

.kpi {
	background: white;
	border: 1px solid var(--line);
	border-radius: 15px;
	min-height: 147px;
	padding: 18px;
	box-shadow: 0 6px 22px #12345c0a;
	transition: .2s;
	position: relative;
	overflow: hidden
}

.kpi:hover {
	transform: translateY(-3px);
	box-shadow: 0 12px 28px #12345c1c
}

.kpi-top {
	display: flex;
	justify-content: space-between;
	align-items: center
}

.kpi-icon {
	width: 46px;
	height: 46px;
	display: grid;
	place-items: center;
	border-radius: 12px;
	font-size: 19px
}

.kpi-title {
	color: #62789c;
	font-size: 12px;
	margin-top: 14px
}

.kpi-value {
	font-size: 25px;
	font-weight: 800;
	margin-top: 3px;
	overflow-wrap: anywhere
}

.kpi-link {
	font-size: 11px;
	color: #0a69ec;
	display: inline-block;
	margin-top: 8px
}

.kpi-arrow {
	color: #9babc5
}

.c-blue {
	background: #e6f1ff;
	color: #086bf1
}

.c-green {
	background: #dff9ec;
	color: #00a76f
}

.c-orange {
	background: #fff1d9;
	color: #f49b0b
}

.c-purple {
	background: #f0e5ff;
	color: #8534de
}

.c-teal {
	background: #dff9f8;
	color: #00a4a1
}

.c-pink {
	background: #ffe8ef;
	color: #ec3a67
}

.c-indigo {
	background: #eae9ff;
	color: #6354de
}

.c-red {
	background: #ffe8e8;
	color: #d94048
}

.panels {
	display: grid;
	grid-template-columns: minmax(0, 1.65fr) minmax(260px, 1fr)
		minmax(220px, .8fr);
	gap: 15px;
	margin-bottom: 17px
}

.panel {
	background: #fff;
	border: 1px solid var(--line);
	border-radius: 15px;
	box-shadow: 0 5px 20px #12345c0a;
	min-width: 0
}

.panel-head {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 12px;
	padding: 17px 18px;
	border-bottom: 1px solid #edf1f8
}

.panel-head h2 {
	font-size: 15px;
	font-weight: 800;
	margin: 0
}

.panel-head small {
	display: block;
	font-size: 11px;
	color: var(--muted);
	margin-top: 5px
}

.panel-head i {
	color: #086bf1;
	margin-right: 8px
}

.panel-link {
	font-size: 11px;
	background: #eff6ff;
	border: 1px solid #e0ebff;
	color: #086bf1;
	border-radius: 8px;
	padding: 7px 11px;
	white-space: nowrap
}

.chart-area {
	height: 235px;
	padding: 14px 16px 18px
}

.donut-wrap {
	height: 235px;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 15px
}

.donut-wrap canvas {
	max-height: 210px
}

.quick {
	padding: 13px
}

.quick a {
	display: flex;
	align-items: center;
	justify-content: space-between;
	color: white;
	border-radius: 10px;
	padding: 13px 14px;
	font-weight: 700;
	margin-bottom: 10px
}

.quick a:last-child {
	margin-bottom: 0
}

.q-blue {
	background: linear-gradient(90deg, #0068ed, #188cff)
}

.q-green {
	background: linear-gradient(90deg, #00a876, #13c38b)
}

.q-orange {
	background: linear-gradient(90deg, #ff9412, #ffae1e)
}

.q-purple {
	background: linear-gradient(90deg, #7139e7, #995cf5)
}

.bottom {
	display: grid;
	grid-template-columns: minmax(0, 2fr) minmax(260px, 1fr);
	gap: 15px
}

.table-wrap {
	overflow-x: auto
}

.jobs {
	width: 100%;
	border-collapse: collapse;
	white-space: nowrap
}

.jobs th {
	font-size: 11px;
	color: #647898;
	background: #f5f8fd;
	text-align: left;
	padding: 13px 15px
}

.jobs td {
	padding: 13px 15px;
	border-top: 1px solid #edf1f7;
	font-size: 12px
}

.jobs tbody tr:hover {
	background: #f7fbff
}

.status {
	display: inline-block;
	padding: 5px 10px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 700
}

.s-pending {
	background: #fff1c9;
	color: #b27800
}

.s-completed {
	background: #d7f7e5;
	color: #087a43
}

.s-progress {
	background: #deedff;
	color: #0664c8
}

.s-other {
	background: #f1e6ff;
	color: #7833ad
}

.empty {
	padding: 28px !important;
	color: #8290a9;
	text-align: center
}

.activity {
	padding: 18px
}

.activity-row {
	display: flex;
	gap: 11px;
	padding: 10px 0;
	border-bottom: 1px solid #f0f3f8
}

.activity-row:last-child {
	border-bottom: 0
}

.activity-icon {
	height: 34px;
	width: 34px;
	border-radius: 10px;
	display: grid;
	place-items: center;
	flex-shrink: 0
}

.activity-row b {
	font-size: 12px
}

.activity-row small {
	display: block;
	color: #8190aa;
	font-size: 11px;
	margin-top: 4px
}

.notice {
	padding: 13px 15px;
	background: #f4f8ff;
	border: 1px solid #e5edf9;
	border-radius: 10px;
	color: #657899;
	font-size: 12px;
	margin: 12px 15px 15px
}

.api-error {
	font-size: 11px;
	color: #b73a3a;
	margin-top: 5px
}

.loading {
	color: #8c9ab1
}

.overlay {
	display: none
}

@media ( max-width :1350px) {
	.panels {
		grid-template-columns: 1.5fr 1fr
	}
	.panels .panel:last-child {
		grid-column: 1/-1
	}
	.quick {
		display: grid;
		grid-template-columns: repeat(4, 1fr);
		gap: 10px
	}
	.quick a {
		margin: 0
	}
}

@media ( max-width :1100px) {
	.kpis {
		grid-template-columns: repeat(2, 1fr)
	}
	.panels {
		grid-template-columns: 1fr 1fr
	}
	.bottom {
		grid-template-columns: 1fr
	}
}

@media ( max-width :760px) {
	.sidebar {
		transform: translateX(-100%);
		transition: .25s
	}
	.sidebar.open {
		transform: translateX(0)
	}
	.overlay.show {
		display: block;
		position: fixed;
		inset: 0;
		background: #071b3d80;
		z-index: 40
	}
	.main {
		margin-left: 0
	}
	.mobile-toggle {
		display: block
	}
	.topbar {
		padding: 0 13px;
		height: 65px
	}
	.search-wrap {
		width: 100%;
		padding: 9px 12px
	}
	.date-chip, .admin-label {
		display: none
	}
	.top-right {
		gap: 10px
	}
	.content {
		padding: 15px
	}
	.hero:after {
		opacity: .25;
		width: 65%
	}
	.hero:before {
		display: none
	}
	.hero h1 {
		font-size: 24px
	}
	.hero {
		padding: 20px
	}
	.panels {
		grid-template-columns: 1fr
	}
	.quick {
		grid-template-columns: 1fr 1fr
	}
	.kpis {
		gap: 10px
	}
	.kpi {
		padding: 14px
	}
	.kpi-value {
		font-size: 22px
	}
}

@media ( max-width :460px) {
	.kpis {
		grid-template-columns: 1fr 1fr
	}
	.quick {
		grid-template-columns: 1fr
	}
	.hero-pill {
		display: none
	}
	.top-right .fa-bell {
		display: none
	}
}

/* ===== Premium purple industrial theme ===== */
:root {
	--navy: #24105f;
	--navy2: #38108b;
	--blue: #6b2cff;
	--text: #15133d;
	--muted: #77739c;
	--line: #e9e4fb;
	--bg: #f6f3ff
}

body {
	background: linear-gradient(135deg, #f8f6ff 0%, #f0edff 55%, #f8faff 100%);
	color: #17143f
}

.sidebar {
	background: linear-gradient(180deg, #2d0878 0%, #3b0b91 45%, #170747 100%);
	box-shadow: 5px 0 28px rgba(48, 14, 118, .2)
}

.brand {
	border-bottom: 1px solid #ffffff20
}

.brand i {
	color: #e5d6ff
}

.side-nav>a:hover, .menu-toggle:hover, .side-nav>a.active {
	background: linear-gradient(105deg, #762bff, #bd68ff);
	box-shadow: 0 5px 18px #8c3cff40
}

.submenu a {
	border-left-color: #a786e9
}

.side-foot {
	border-color: #ffffff24
}

.topbar {
	background: #ffffffd9;
	border-bottom-color: #e8e0ff
}

.mobile-toggle {
	background: #eadfff;
	color: #5921bc
}

.search-wrap {
	box-shadow: 0 4px 18px #3b17690d;
	border-color: #e4dcfa
}

.avatar {
	background: linear-gradient(135deg, #6726e8, #a75bff);
	box-shadow: 0 4px 12px #702ee533
}

.content {
	padding-top: 20px
}

.hero {
	background: linear-gradient(108deg, #35108c 0%, #6d2be7 44%, #271064 100%);
	border-color: #6c3cce;
	color: #fff;
	box-shadow: 0 10px 28px #5420a522
}

.hero:after {
	width: 42%;
	background: linear-gradient(90deg, #6a2be733 0%, #29106435 35%, #16073dc4 100%),
		url('https://images.unsplash.com/photo-1565043589221-1a6fd9ae45c7?auto=format&fit=crop&w=1200&q=85')
		center/cover
}

.hero:before {
	background: #ffb02e
}

.hero h1 {
	color: #fff
}

.hero p, .eyebrow {
	color: #eee5ff
}

.hero-pill {
	background: #ffffff20;
	color: #fff;
	border: 1px solid #ffffff35
}

.kpi, .panel {
	border-color: #e9e3fb;
	box-shadow: 0 7px 24px rgba(58, 25, 120, .07)
}

.kpi:hover {
	box-shadow: 0 14px 30px rgba(82, 35, 160, .15)
}

.kpi-arrow {
	color: #7952c9
}

.kpi-link {
	color: #6424db
}

.panel-head {
	border-bottom-color: #eee9fb
}

.panel-head i {
	color: #752aff
}

.panel-link {
	background: #f3edff;
	border-color: #e5d8ff;
	color: #6424d9
}

.jobs th {
	background: #f6f2ff;
	color: #65558e
}

.jobs td {
	border-top-color: #f0ebfc
}

.jobs tbody tr:hover {
	background: #fbf9ff
}

.q-blue {
	background: linear-gradient(100deg, #5a18e8, #8c35ff)
}

.q-green {
	background: linear-gradient(100deg, #04a875, #13c98d)
}

.q-orange {
	background: linear-gradient(100deg, #ff8b08, #ffb020)
}

.q-purple {
	background: linear-gradient(100deg, #8c36ec, #b45dff)
}

.notice {
	background: #f8f5ff;
	border-color: #e8ddff
}

.activity-row {
	border-bottom-color: #f0ebfc
}

@media ( max-width :760px) {
	.hero:after {
		opacity: .35;
		width: 75%
	}
}
</style>
</head>
<body>
	<div class="overlay" id="overlay" onclick="toggleSidebar(false)"></div>
	<aside class="sidebar" id="sidebar">
		<div class="brand">
			<i class="fa-solid fa-gear"></i>
			<div>
				<b>SMART TOOL ROOM</b><small>Production Management System</small>
			</div>
		</div>
		<nav class="side-nav">
			<a class="active" href="AdminDashboard.jsp"><i
				class="fa-solid fa-house"></i> Dashboard</a>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#customerMenu">
				<i class="fa-solid fa-users"></i> Customer Management <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="customerMenu">
				<a href="AddCustomer.jsp">Add Customer</a><a href="ViewCustomer.jsp">View
					Customers</a>
			</div>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#workerMenu">
				<i class="fa-solid fa-helmet-safety"></i> Worker Management <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="workerMenu">
				<a href="AddWorker.jsp">Add Worker</a><a href="ViewWorker.jsp">View
					Worker</a>
			</div>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#machineMenu">
				<i class="fa-solid fa-gears"></i> Machine Management <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="machineMenu">
				<a href="AddMachine.jsp">Add Machine</a><a href="ViewMachine.jsp">View
					Machine</a>
			</div>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#jobMenu">
				<i class="fa-solid fa-clipboard-list"></i> Job Order Management <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="jobMenu">
				<a href="AddJobOrder.jsp">Create Job</a><a href="ViewJobOrder.jsp">View
					Job Order</a>
			</div>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#materialMenu">
				<i class="fa-solid fa-box"></i> Material Management <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="materialMenu">
				<a href="AddMaterial.jsp">Add Material</a><a href="MaterialList.jsp">View
					Materials</a><a href="AllocateMaterial.jsp">Allocate Material</a><a
					href="MaterialConsumption.jsp">Material Consumption</a>
			</div>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#invoiceMenu">
				<i class="fa-solid fa-file-invoice"></i> Invoice Management <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="invoiceMenu">
				<a href="GenerateInvoice.jsp">Generate Invoice</a><a
					href="ViewInvoice.jsp">View Invoice</a>
			</div>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#paymentMenu">
				<i class="fa-solid fa-credit-card"></i> Payment Management <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="paymentMenu">
				<a href="AddPayment.jsp">Receive Payment</a><a
					href="ViewPayment.jsp">Payment History</a>
			</div>
			<button class="menu-toggle" data-bs-toggle="collapse"
				data-bs-target="#reportsMenu">
				<i class="fa-solid fa-chart-column"></i> Reports <i
					class="fa-solid fa-chevron-down chev"></i>
			</button>
			<div class="collapse submenu" id="reportsMenu">
				<a href="CustomerReport.jsp">Customer Report</a><a
					href="WorkerReport.jsp">Worker Report</a><a
					href="MachineReport.jsp">Machine Report</a><a href="JobReport.jsp">Job
					Report</a><a href="PaymentReport.jsp">Payment / Revenue Report</a>
			</div>
			<a href="Logout.jsp"><i class="fa-solid fa-right-from-bracket"></i>
				Logout</a>
				<a href="AdminCreateAdmin.jsp" class="sidebar-link">
    <i class="fa-solid fa-user-shield"></i>
    <span>Create New Admin</span>
</a>
		</nav>
		<div class="side-foot">Smart Tool Room &nbsp; • &nbsp; Admin
			Portal</div>
	</aside>
	<div class="main">
		<header class="topbar">
			<button class="mobile-toggle" onclick="toggleSidebar(true)"
				aria-label="Open menu">
				<i class="fa-solid fa-bars"></i>
			</button>
			<div class="search-wrap">
				<i class="fa-solid fa-magnifying-glass"></i><input id="quickSearch"
					placeholder="Search pages: customer, job, material..."
					aria-label="Search pages" onkeydown="searchPages(event)">
			</div>
			<div class="top-right">
				<span class="date-chip"><i
					class="fa-regular fa-calendar me-2"></i><span id="todayDate"></span></span><i
					class="fa-regular fa-bell" style="font-size: 19px; color: #17345c"
					title="Notifications not connected"></i><span class="avatar">A</span>
				<div class="admin-label">
					Admin<small>Administrator</small>
				</div>
			</div>
		</header>
		<main class="content">
			<section class="hero">
				<div class="hero-text">
					<div class="eyebrow">Welcome back, Admin!</div>
					<h1>
						Admin Dashboard <span class="hero-pill"><i
							class="fa-solid fa-circle-check"></i> Production Overview</span>
					</h1>
					<p>Monitor tool room operations, track progress and manage
						resources efficiently.</p>
				</div>
			</section>
			<section class="kpis">
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-blue"><i class="fa-solid fa-users"></i></span><a
							href="ViewCustomer.jsp" class="kpi-arrow"><i
							class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Total Customers</div>
					<div class="kpi-value loading" id="totalCustomer">—</div>
					<a class="kpi-link" href="ViewCustomer.jsp">View customers →</a>
				</div>
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-green"><i
							class="fa-solid fa-helmet-safety"></i></span><a href="ViewWorker.jsp"
							class="kpi-arrow"><i class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Total Workers</div>
					<div class="kpi-value loading" id="totalWorker">—</div>
					<a class="kpi-link" href="ViewWorker.jsp">View workers →</a>
				</div>
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-orange"><i
							class="fa-solid fa-industry"></i></span><a href="ViewMachine.jsp"
							class="kpi-arrow"><i class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Total Machines</div>
					<div class="kpi-value loading" id="totalmachine">—</div>
					<a class="kpi-link" href="ViewMachine.jsp">View machines →</a>
				</div>
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-purple"><i
							class="fa-solid fa-clipboard-list"></i></span><a href="ViewJobOrder.jsp"
							class="kpi-arrow"><i class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Pending Jobs</div>
					<div class="kpi-value loading" id="pendingJob">—</div>
					<a class="kpi-link" href="ViewJobOrder.jsp">View job orders →</a>
				</div>
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-teal"><i
							class="fa-solid fa-circle-check"></i></span><a href="ViewJobOrder.jsp"
							class="kpi-arrow"><i class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Completed Jobs</div>
					<div class="kpi-value loading" id="completedJob">—</div>
					<a class="kpi-link" href="ViewJobOrder.jsp">View completed jobs
						→</a>
				</div>
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-pink"><i
							class="fa-solid fa-indian-rupee-sign"></i></span><a
							href="ViewPayment.jsp" class="kpi-arrow"><i
							class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Total Revenue</div>
					<div class="kpi-value loading" id="totalRevenue">—</div>
					<a class="kpi-link" href="ViewPayment.jsp">View payments →</a>
				</div>
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-indigo"><i
							class="fa-solid fa-calendar-day"></i></span><a href="ViewPayment.jsp"
							class="kpi-arrow"><i class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Today's Revenue</div>
					<div class="kpi-value loading" id="todayRevenue">—</div>
					<a class="kpi-link" href="ViewPayment.jsp">View payments →</a>
				</div>
				<div class="kpi">
					<div class="kpi-top">
						<span class="kpi-icon c-red"><i class="fa-solid fa-wallet"></i></span><a
							href="ViewDueAmount.jsp" class="kpi-arrow"><i
							class="fa-solid fa-chevron-right"></i></a>
					</div>
					<div class="kpi-title">Due Amount</div>
					<div class="kpi-value loading" id="dueAmount">—</div>
					<a class="kpi-link" href="ViewDueAmount.jsp">View dues →</a>
				</div>
			</section>
			<section class="panels">
				<article class="panel">
					<div class="panel-head">
						<div>
							<h2>
								<i class="fa-solid fa-chart-column"></i>Production Overview
							</h2>
							<small>Job orders by status (live data)</small>
						</div>
						<a class="panel-link" href="ViewJobOrder.jsp">View Jobs</a>
					</div>
					<div class="chart-area">
						<canvas id="productionChart"></canvas>
					</div>
				</article>
				<article class="panel">
					<div class="panel-head">
						<div>
							<h2>
								<i class="fa-solid fa-chart-pie"></i>Job Status Distribution
							</h2>
							<small>Live job-order breakdown</small>
						</div>
					</div>
					<div class="donut-wrap">
						<canvas id="jobStatusChart"></canvas>
					</div>
				</article>
				<article class="panel">
					<div class="panel-head">
						<h2>
							<i class="fa-solid fa-bolt"></i>Quick Actions
						</h2>
					</div>
					<div class="quick">
						<a class="q-blue" href="AddJobOrder.jsp"><span>＋ New
								Job Order</span><i class="fa-solid fa-arrow-right"></i></a><a
							class="q-green" href="AddCustomer.jsp"><span>＋ Add
								Customer</span><i class="fa-solid fa-arrow-right"></i></a><a
							class="q-orange" href="AddMaterial.jsp"><span>＋ Add
								Material</span><i class="fa-solid fa-arrow-right"></i></a><a
							class="q-purple" href="AddMachine.jsp"><span>＋ Add
								Machine</span><i class="fa-solid fa-arrow-right"></i></a>
					</div>
				</article>
			</section>
			<section class="bottom">
				<article class="panel">
					<div class="panel-head">
						<div>
							<h2>
								<i class="fa-solid fa-clipboard-list"></i>Recent Job Orders
							</h2>
							<small>Latest production job records</small>
						</div>
						<a class="panel-link" href="ViewJobOrder.jsp">View All</a>
					</div>
					<div class="table-wrap">
						<table class="jobs">
							<thead>
								<tr>
									<th>Job No</th>
									<th>Part Name</th>
									<th>Customer ID</th>
									<th>Status</th>
									<th>Date</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody id="recentJobsBody">
								<tr>
									<td colspan="6" class="empty">Loading job orders...</td>
								</tr>
							</tbody>
						</table>
					</div>
				</article>
				<article class="panel">
					<div class="panel-head">
						<div>
							<h2>
								<i class="fa-solid fa-circle-info"></i>Operations Center
							</h2>
							<small>Shortcuts to your management modules</small>
						</div>
					</div>
					<div class="activity">
						<div class="activity-row">
							<span class="activity-icon c-blue"><i
								class="fa-solid fa-box"></i></span>
							<div>
								<b>Inventory & Materials</b><small>View material stock
									and allocation</small><a class="kpi-link" href="MaterialList.jsp">Open
									Inventory →</a>
							</div>
						</div>
						<div class="activity-row">
							<span class="activity-icon c-orange"><i
								class="fa-solid fa-gears"></i></span>
							<div>
								<b>Machine Management</b><small>Manage production
									equipment</small><a class="kpi-link" href="ViewMachine.jsp">Open
									Machines →</a>
							</div>
						</div>
						<div class="activity-row">
							<span class="activity-icon c-green"><i
								class="fa-solid fa-money-bill-wave"></i></span>
							<div>
								<b>Payments & Revenue</b><small>Review payments and dues</small><a
									class="kpi-link" href="ViewPayment.jsp">Open Payments →</a>
							</div>
						</div>
						<div class="activity-row">
							<span class="activity-icon c-purple"><i
								class="fa-solid fa-chart-line"></i></span>
							<div>
								<b>Reports</b><small>Access job and payment reports</small><a
									class="kpi-link" href="JobReport.jsp">Open Reports →</a>
							</div>
						</div>
					</div>
					<div class="notice">Dashboard numbers and job charts use
						backend API data. If an endpoint is unavailable, the corresponding
						metric shows “—”.</div>
				</article>
			</section>
		</main>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	<script>
const API='http://localhost:8082';
const formatINR=n=>'₹ '+Number(n).toLocaleString('en-IN',{maximumFractionDigits:2});
function extractNumber(data){if(typeof data==='number')return data;if(typeof data==='string'&&data.trim()!==''&&!isNaN(Number(data)))return Number(data);if(data&&typeof data==='object'){for(const key of ['count','total','amount','revenue','totalRevenue','todayRevenue','totalDue','dueAmount','value','result'])if(data[key]!==undefined&&data[key]!==null&&!isNaN(Number(data[key])))return Number(data[key]);}return null;}
async function getJSON(path){const response=await fetch(API+path);if(!response.ok)throw new Error('HTTP '+response.status+' '+path);return response.json();}
async function loadMetric(id,path,currency){const el=document.getElementById(id);try{const value=extractNumber(await getJSON(path));if(value===null)throw new Error('Unexpected API response');el.textContent=currency?formatINR(value):value.toLocaleString('en-IN');el.classList.remove('loading');}catch(e){console.error(id,e);el.textContent='—';el.title='Unable to load from '+path;}}
function safeText(value){return String(value===null||value===undefined?'—':value).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));}
function jobField(job,...names){for(const name of names)if(job[name]!==undefined&&job[name]!==null)return job[name];return null;}
function normalizeStatus(s){const v=String(s||'').toLowerCase();if(v.includes('complet')||v==='done')return 'completed';if(v.includes('progress')||v.includes('working'))return 'progress';if(v.includes('pend'))return 'pending';return 'other';}
let productionChart,jobStatusChart;
function drawCharts(jobs){if(typeof Chart==='undefined')return;const counts={pending:0,progress:0,completed:0,other:0};jobs.forEach(j=>counts[normalizeStatus(jobField(j,'status','jobStatus'))]++);const labels=['Pending','In Progress','Completed','Other'];const values=[counts.pending,counts.progress,counts.completed,counts.other];const colors=['#ffa51b','#1679fa','#14bd83','#8555e9'];if(productionChart)productionChart.destroy();if(jobStatusChart)jobStatusChart.destroy();productionChart=new Chart(document.getElementById('productionChart'),{type:'bar',data:{labels,datasets:[{label:'Jobs',data:values,backgroundColor:colors,borderRadius:8,maxBarThickness:75}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true,ticks:{precision:0}},x:{grid:{display:false}}}}});jobStatusChart=new Chart(document.getElementById('jobStatusChart'),{type:'doughnut',data:{labels,datasets:[{data:values,backgroundColor:colors,borderWidth:4,borderColor:'#fff'}]},options:{responsive:true,maintainAspectRatio:false,cutout:'66%',plugins:{legend:{position:'bottom',labels:{boxWidth:10,font:{size:10},padding:12}}}}});}
async function loadJobs(){const tbody=document.getElementById('recentJobsBody');try{const response=await getJSON('/joborder/view');const jobs=Array.isArray(response)?response:(Array.isArray(response.content)?response.content:(Array.isArray(response.data)?response.data:null));if(!jobs)throw new Error('Job API did not return a list');drawCharts(jobs);const sorted=jobs.slice().sort((a,b)=>Number(jobField(b,'jobId','job_id','id')||0)-Number(jobField(a,'jobId','job_id','id')||0));if(!sorted.length){tbody.innerHTML='<tr><td colspan="6" class="empty">No job orders found.</td></tr>';return;}tbody.innerHTML=sorted.slice(0,6).map(j=>{const id=jobField(j,'jobId','job_id','id');const status=String(jobField(j,'status','jobStatus')||'Unknown');const cls=normalizeStatus(status);const date=jobField(j,'orderDate','order_date','createdDate');return '<tr><td><b>JOB-'+safeText(id)+'</b></td><td>'+safeText(jobField(j,'jobName','job_name','partName'))+'</td><td>'+safeText(jobField(j,'customerId','customer_id'))+'</td><td><span class="status s-'+cls+'">'+safeText(status)+'</span></td><td>'+safeText(date)+'</td><td><a href="ViewJobOrder.jsp" class="kpi-link">View →</a></td></tr>';}).join('');}catch(e){console.error('Job order API:',e);tbody.innerHTML='<tr><td colspan="6" class="empty">Could not load jobs. Check /joborder/view API.</td></tr>';document.getElementById('productionChart').parentElement.innerHTML='<div class="empty">Job chart unavailable until the Job Order API responds.</div>';document.getElementById('jobStatusChart').parentElement.innerHTML='<div class="empty">Status chart unavailable.</div>';}}
function toggleSidebar(open){document.getElementById('sidebar').classList.toggle('open',open);document.getElementById('overlay').classList.toggle('show',open);}
function searchPages(event){if(event.key!=='Enter')return;const q=event.target.value.trim().toLowerCase();const routes=[['customer','ViewCustomer.jsp'],['worker','ViewWorker.jsp'],['machine','ViewMachine.jsp'],['job','ViewJobOrder.jsp'],['material','MaterialList.jsp'],['invoice','ViewInvoice.jsp'],['payment','ViewPayment.jsp'],['report','JobReport.jsp']];const found=routes.find(r=>q.includes(r[0]));if(found)window.location.href=found[1];else if(q)alert('Search a module name: customer, worker, machine, job, material, invoice, payment or report.');}
document.getElementById('todayDate').textContent=new Date().toLocaleDateString('en-IN',{day:'2-digit',month:'short',year:'numeric'});
[['totalCustomer','/customer/count',false],['totalWorker','/worker/count',false],['totalmachine','/machine/count',false],['pendingJob','/joborder/pendingcount',false],['completedJob','/joborder/completedcount',false],['totalRevenue','/payment/totalrevenue',true],['todayRevenue','/payment/todayrevenue',true],['dueAmount','/payment/totaldue',true]].forEach(item=>loadMetric(...item));
loadJobs();
</script>
	<script src="js/login.js"></script>
</body>
</html>
