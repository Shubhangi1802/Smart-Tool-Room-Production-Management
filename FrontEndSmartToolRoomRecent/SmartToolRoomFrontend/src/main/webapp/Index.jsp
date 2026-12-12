<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Smart Tool Room | Production Management System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

:root {
    --purple: #5b16c9;
    --purple-dark: #291064;
    --purple-light: #eee6ff;
    --blue: #0878f9;
    --blue-dark: #064caf;
    --blue-light: #e8f3ff;
    --green: #078849;
    --green-dark: #056638;
    --green-light: #e8f8ef;
    --navy: #101b4c;
    --text: #26345b;
    --muted: #58698d;
}

html {
    scroll-behavior: smooth;
}

body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    color: var(--text);
    background: #f7f8ff;
}

/* Main page background */
.page-shell {
    position: relative;
    overflow: hidden;
    min-height: 100vh;
    isolation: isolate;
    background:
        linear-gradient(
            115deg,
            rgba(247, 247, 255, .98),
            rgba(234, 240, 255, .91)
        );
}

/* Use your own CNC photo here */
.industrial-background {
    position: absolute;
    inset: 0 0 auto;
    height: 500px;
    z-index: -2;
    background:
        linear-gradient(
            90deg,
            rgba(239, 240, 255, .96) 0%,
            rgba(238, 241, 255, .86) 43%,
            rgba(238, 241, 255, .40) 100%
        ),
        url("images/cnc-machine.jpg") center 43% / cover no-repeat;
}

.page-shell::before {
    content: "";
    position: absolute;
    top: 10px;
    left: -150px;
    width: 400px;
    height: 400px;
    border-radius: 50%;
    border: 55px solid rgba(100, 57, 215, .07);
    z-index: -1;
    pointer-events: none;
}

.page-shell::after {
    content: "";
    position: absolute;
    top: 130px;
    right: -140px;
    width: 400px;
    height: 400px;
    border-radius: 50%;
    border: 50px solid rgba(22, 124, 255, .07);
    z-index: -1;
    pointer-events: none;
}

/* Header */
.top-header {
    max-width: 1500px;
    margin: 0 auto;
    padding: 26px 5.5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
}

.brand {
    display: flex;
    align-items: center;
    gap: 15px;
}

.brand-icon {
    font-size: 50px;
    color: var(--purple);
    line-height: 1;
}

.brand-name {
    font-size: clamp(20px, 2.2vw, 30px);
    font-weight: 900;
    letter-spacing: -.5px;
    color: var(--navy);
    line-height: 1.2;
}

.brand-name span {
    color: var(--purple);
}

.brand-subtitle {
    margin-top: 5px;
    font-size: 15px;
    font-weight: 650;
    color: #475981;
}

.header-tagline {
    margin-top: 5px;
    font-size: 12px;
    color: var(--muted);
    letter-spacing: .4px;
}

.header-actions {
    display: flex;
    align-items: center;
    gap: 10px;
}

.header-pill {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 11px 15px;
    background: rgba(255, 255, 255, .82);
    border: 1px solid rgba(122, 118, 205, .18);
    border-radius: 24px;
    color: var(--purple-dark);
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
}

/* Hero heading */
.hero {
    max-width: 1500px;
    margin: 0 auto;
    padding: 10px 5.5% 20px;
}

.hero-content {
    display: grid;
    grid-template-columns: 1fr auto;
    align-items: center;
    gap: 30px;
}

.eyebrow {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 12px;
    color: var(--purple);
    text-transform: uppercase;
    font-size: 12px;
    font-weight: 850;
    letter-spacing: 2px;
}

.eyebrow-line {
    width: 40px;
    height: 4px;
    border-radius: 5px;
    background: var(--purple);
}

.hero h1 {
    max-width: 750px;
    color: var(--navy);
    font-size: clamp(33px, 4vw, 52px);
    line-height: 1.08;
    font-weight: 900;
    letter-spacing: -1.2px;
    margin: 0 0 12px;
}

.hero h1 span {
    color: var(--purple);
}

.hero-description {
    max-width: 670px;
    color: #4c5b81;
    font-size: 15px;
    line-height: 1.8;
    margin: 0;
}

.hero-highlight {
    min-width: 205px;
    padding: 18px;
    border: 1px solid rgba(129, 107, 221, .22);
    border-radius: 16px;
    background: rgba(255, 255, 255, .80);
    box-shadow: 0 8px 25px rgba(64, 52, 140, .07);
}

.highlight-item {
    display: flex;
    align-items: center;
    gap: 12px;
    margin: 9px 0;
    color: #3b426c;
    font-size: 12px;
    font-weight: 700;
}

.highlight-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 35px;
    height: 35px;
    flex-shrink: 0;
    border-radius: 10px;
    background: var(--purple-light);
    color: var(--purple);
    font-size: 17px;
}

/* Information chips */
.stats-row {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    margin: 25px 0 24px;
}

.stat-chip {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 10px 14px;
    border: 1px solid rgba(119, 111, 200, .15);
    border-radius: 12px;
    background: rgba(255, 255, 255, .85);
    min-width: 132px;
}

.stat-icon {
    width: 37px;
    height: 37px;
    border-radius: 10px;
    background: var(--purple-light);
    color: var(--purple);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 18px;
}

.stat-title {
    font-size: 12px;
    font-weight: 800;
    color: var(--navy);
}

.stat-caption {
    color: #71809f;
    font-size: 10px;
    margin-top: 2px;
}

/* Role cards */
.roles-section {
    max-width: 1500px;
    margin: 0 auto;
    padding: 8px 5.5% 35px;
}

.role-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 22px;
}

.role-card {
    position: relative;
    display: flex;
    flex-direction: column;
    min-width: 0;
    padding: 25px 24px 23px;
    border-radius: 20px;
    background: rgba(255, 255, 255, .94);
    border: 1px solid rgba(131, 130, 204, .17);
    box-shadow: 0 14px 35px rgba(52, 53, 120, .10);
    overflow: hidden;
    transition: transform .25s, box-shadow .25s;
}

.role-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 20px 38px rgba(52, 53, 120, .16);
}

.role-card::after {
    content: "";
    position: absolute;
    right: -42px;
    bottom: -72px;
    width: 180px;
    height: 180px;
    border-radius: 50%;
    pointer-events: none;
}

.admin-card::after {
    background: rgba(119, 50, 235, .09);
}

.customer-card::after {
    background: rgba(0, 119, 255, .09);
}

.worker-card::after {
    background: rgba(0, 162, 91, .09);
}

.role-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 18px;
}

.role-icon {
    width: 68px;
    height: 68px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 18px;
    color: white;
    font-size: 30px;
    box-shadow: 0 8px 18px rgba(35, 27, 100, .13);
}

.admin-card .role-icon {
    background: linear-gradient(135deg, #4510ab, #8c35ef);
}

.customer-card .role-icon {
    background: linear-gradient(135deg, #0565df, #2795ff);
}

.worker-card .role-icon {
    background: linear-gradient(135deg, #04723e, #16b76c);
}

.role-watermark {
    font-size: 58px;
    opacity: .10;
    line-height: 1;
}

.admin-card .role-watermark {
    color: var(--purple);
}

.customer-card .role-watermark {
    color: var(--blue);
}

.worker-card .role-watermark {
    color: var(--green);
}

.role-name {
    font-size: clamp(23px, 2vw, 29px);
    font-weight: 900;
    letter-spacing: -.4px;
    margin: 0 0 9px;
    color: var(--navy);
}

.role-description {
    font-size: 14px;
    line-height: 1.65;
    color: #4f5c80;
    min-height: 47px;
    margin-bottom: 14px;
}

.role-divider {
    width: 43px;
    height: 4px;
    border-radius: 8px;
    margin-bottom: 17px;
}

.admin-card .role-divider {
    background: var(--purple);
}

.customer-card .role-divider {
    background: var(--blue);
}

.worker-card .role-divider {
    background: var(--green);
}

.role-features {
    list-style: none;
    padding: 0;
    margin: 0 0 23px;
    flex: 1;
}

.role-features li {
    display: flex;
    align-items: center;
    gap: 10px;
    margin: 13px 0;
    color: #475780;
    font-size: 13px;
}

.admin-card .role-features i {
    color: var(--purple);
}

.customer-card .role-features i {
    color: var(--blue);
}

.worker-card .role-features i {
    color: var(--green);
}

.role-features i {
    width: 17px;
    font-size: 15px;
}

.login-link {
    position: relative;
    z-index: 2;
    width: 100%;
    min-height: 51px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    padding: 13px 19px;
    border-radius: 13px;
    color: white;
    font-size: 14px;
    font-weight: 800;
    text-decoration: none;
    transition: filter .2s, transform .2s;
}

.login-link:hover {
    color: white;
    filter: brightness(.93);
    transform: translateY(-1px);
}

.login-link i {
    font-size: 19px;
}

.admin-card .login-link {
    background: linear-gradient(100deg, #4811ac, #842cf0);
    box-shadow: 0 8px 18px rgba(94, 30, 204, .20);
}

.customer-card .login-link {
    background: linear-gradient(100deg, #0561df, #228bff);
    box-shadow: 0 8px 18px rgba(0, 104, 235, .18);
}

.worker-card .login-link {
    background: linear-gradient(100deg, #04743e, #0ca75d);
    box-shadow: 0 8px 18px rgba(0, 131, 70, .18);
}

/* Project features */
.features-section {
    padding: 25px 5.5%;
    background: rgba(255, 255, 255, .88);
    border-top: 1px solid rgba(121, 127, 210, .12);
    border-bottom: 1px solid rgba(121, 127, 210, .12);
}

.features-grid {
    max-width: 1380px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 15px;
}

.feature-box {
    display: flex;
    align-items: center;
    gap: 13px;
    min-width: 0;
    padding: 8px 12px;
    border-right: 1px solid #e0e2f4;
}

.feature-box:last-child {
    border-right: 0;
}

.feature-box-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 54px;
    height: 54px;
    flex-shrink: 0;
    border-radius: 14px;
    background: var(--purple-light);
    color: var(--purple);
    font-size: 24px;
}

.feature-box:nth-child(2) .feature-box-icon {
    background: var(--blue-light);
    color: var(--blue);
}

.feature-box:nth-child(3) .feature-box-icon {
    background: var(--green-light);
    color: var(--green);
}

.feature-box:nth-child(4) .feature-box-icon {
    background: #e8e9ff;
    color: #5145ce;
}

.feature-box h3 {
    font-size: 13px;
    font-weight: 850;
    line-height: 1.4;
    color: var(--navy);
    margin: 0 0 5px;
}

.feature-box p {
    color: #667493;
    font-size: 11px;
    line-height: 1.5;
    margin: 0;
}

/* Footer */
.footer {
    color: #f2edff;
    background: linear-gradient(105deg, #291064, #211052 65%, #382078);
    padding: 21px 5.5%;
    text-align: center;
}

.footer-title {
    font-size: 12px;
    line-height: 1.8;
}

.footer-subtitle {
    color: #d5c8f7;
    font-size: 11px;
    margin-top: 4px;
}

/* Responsive */
@media (max-width: 1100px) {
    .hero-highlight {
        display: none;
    }

    .role-grid {
        gap: 15px;
    }

    .role-card {
        padding: 20px 18px;
    }

    .features-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .feature-box:nth-child(2) {
        border-right: 0;
    }
}

@media (max-width: 760px) {
    .top-header {
        padding: 20px 5%;
    }

    .brand-icon {
        font-size: 38px;
    }

    .brand-subtitle {
        font-size: 12px;
    }

    .header-tagline,
    .header-pill {
        display: none;
    }

    .hero {
        padding: 15px 5% 10px;
    }

    .hero h1 {
        font-size: 36px;
    }

    .hero-description {
        font-size: 14px;
    }

    .stats-row {
        gap: 8px;
    }

    .stat-chip {
        flex: 1 1 calc(50% - 8px);
        min-width: 0;
    }

    .roles-section {
        padding: 8px 5% 25px;
    }

    .role-grid {
        grid-template-columns: 1fr;
        gap: 17px;
    }

    .role-card {
        padding: 23px;
    }

    .role-name {
        font-size: 26px;
    }

    .role-description {
        min-height: auto;
    }

    .features-grid {
        grid-template-columns: 1fr;
    }

    .feature-box,
    .feature-box:nth-child(2) {
        border-right: 0;
        border-bottom: 1px solid #e0e2f4;
        padding: 12px 8px;
    }

    .feature-box:last-child {
        border-bottom: 0;
    }
}

@media (max-width: 420px) {
    .brand {
        gap: 10px;
    }

    .brand-name {
        font-size: 20px;
    }

    .brand-icon {
        font-size: 31px;
    }

    .hero h1 {
        font-size: 31px;
    }

    .stat-chip {
        padding: 9px;
    }

    .stat-icon {
        width: 32px;
        height: 32px;
        font-size: 16px;
    }
}
</style>
</head>

<body>

<div class="page-shell">

    <div class="industrial-background"></div>

    <!-- HEADER -->
    <header class="top-header">
        <div class="brand">
            <div class="brand-icon">
                <i class="bi bi-gear-wide-connected"></i>
            </div>

            <div>
                <div class="brand-name">
                    SMART <span>TOOL ROOM</span>
                </div>
                <div class="brand-subtitle">
                    Production Management System
                </div>
                <div class="header-tagline">
                    Smart Manufacturing • Better Productivity
                </div>
            </div>
        </div>

        <div class="header-actions">
            <span class="header-pill">
                <i class="bi bi-shield-check"></i>
                Role-Based Secure Access
            </span>
        </div>
    </header>

    <!-- HERO -->
    <section class="hero">

        <div class="hero-content">

            <div>
                <div class="eyebrow">
                    <span class="eyebrow-line"></span>
                    Smart Manufacturing • Better Productivity
                </div>

                <h1>
                    SMART TOOL ROOM
                    <span>Smarter Production. Better Control.</span>
                </h1>

                <p class="hero-description">
                    A complete production management system to manage
                    customers, workers, machines, job orders, payments
                    and reports — all in one place.
                </p>

                <div class="stats-row">

                    <div class="stat-chip">
                        <div class="stat-icon">
                            <i class="bi bi-people-fill"></i>
                        </div>
                        <div>
                            <div class="stat-title">Customer Portal</div>
                            <div class="stat-caption">Orders & Invoices</div>
                        </div>
                    </div>

                    <div class="stat-chip">
                        <div class="stat-icon">
                            <i class="bi bi-person-workspace"></i>
                        </div>
                        <div>
                            <div class="stat-title">Worker Portal</div>
                            <div class="stat-caption">Assigned Jobs</div>
                        </div>
                    </div>

                    <div class="stat-chip">
                        <div class="stat-icon">
                            <i class="bi bi-gear-fill"></i>
                        </div>
                        <div>
                            <div class="stat-title">Machine Control</div>
                            <div class="stat-caption">Tools & Equipment</div>
                        </div>
                    </div>

                    <div class="stat-chip">
                        <div class="stat-icon">
                            <i class="bi bi-clipboard2-check-fill"></i>
                        </div>
                        <div>
                            <div class="stat-title">Job Tracking</div>
                            <div class="stat-caption">Production Status</div>
                        </div>
                    </div>

                </div>
            </div>

            <aside class="hero-highlight">
                <div class="highlight-item">
                    <div class="highlight-icon">
                        <i class="bi bi-gear-fill"></i>
                    </div>
                    Precision Manufacturing
                </div>

                <div class="highlight-item">
                    <div class="highlight-icon">
                        <i class="bi bi-graph-up-arrow"></i>
                    </div>
                    Production Tracking
                </div>

                <div class="highlight-item">
                    <div class="highlight-icon">
                        <i class="bi bi-shield-lock-fill"></i>
                    </div>
                    Secure Access
                </div>

                <div class="highlight-item">
                    <div class="highlight-icon">
                        <i class="bi bi-check-circle-fill"></i>
                    </div>
                    Better Productivity
                </div>
            </aside>

        </div>

    </section>

    <!-- LOGIN ROLE CARDS -->
    <section class="roles-section">

        <div class="role-grid">

            <!-- ADMIN: PURPLE -->
            <article class="role-card admin-card">

                <div class="role-top">
                    <div class="role-icon">
                        <i class="bi bi-person-fill-gear"></i>
                    </div>
                    <i class="bi bi-gear-wide-connected role-watermark"></i>
                </div>

                <h2 class="role-name">ADMIN</h2>

                <p class="role-description">
                    Manage the complete production operation,
                    resources and business records.
                </p>

                <div class="role-divider"></div>

                <ul class="role-features">
                    <li>
                        <i class="bi bi-people-fill"></i>
                        Manage Customers
                    </li>
                    <li>
                        <i class="bi bi-person-badge-fill"></i>
                        Manage Workers
                    </li>
                    <li>
                        <i class="bi bi-gear-fill"></i>
                        Manage Machines
                    </li>
                    <li>
                        <i class="bi bi-bar-chart-fill"></i>
                        View Reports
                    </li>
                </ul>

                <a href="AdminLogin.jsp" class="login-link">
                    <span>
                        <i class="bi bi-box-arrow-in-right me-2"></i>
                        Admin Login
                    </span>
                    <i class="bi bi-arrow-right"></i>
                </a>

            </article>

            <!-- CUSTOMER: BLUE -->
            <article class="role-card customer-card">

                <div class="role-top">
                    <div class="role-icon">
                        <i class="bi bi-people-fill"></i>
                    </div>
                    <i class="bi bi-box-seam-fill role-watermark"></i>
                </div>

                <h2 class="role-name">CUSTOMER</h2>

                <p class="role-description">
                    Place production orders, track progress
                    and view your invoices.
                </p>

                <div class="role-divider"></div>

                <ul class="role-features">
                    <li>
                        <i class="bi bi-file-earmark-plus-fill"></i>
                        Place Job Orders
                    </li>
                    <li>
                        <i class="bi bi-search"></i>
                        Track Order Status
                    </li>
                    <li>
                        <i class="bi bi-receipt"></i>
                        View Invoices
                    </li>
                    <li>
                        <i class="bi bi-credit-card-fill"></i>
                        Payment History
                    </li>
                </ul>

                <a href="CustomerLogin.jsp" class="login-link">
                    <span>
                        <i class="bi bi-box-arrow-in-right me-2"></i>
                        Customer Login
                    </span>
                    <i class="bi bi-arrow-right"></i>
                </a>

            </article>

            <!-- WORKER: GREEN -->
            <article class="role-card worker-card">

                <div class="role-top">
                    <div class="role-icon">
                        <i class="bi bi-person-fill-gear"></i>
                    </div>
                    <i class="bi bi-hard-hat-fill role-watermark"></i>
                </div>

                <h2 class="role-name">WORKER</h2>

                <p class="role-description">
                    View and manage assigned jobs, update
                    status and complete production work.
                </p>

                <div class="role-divider"></div>

                <ul class="role-features">
                    <li>
                        <i class="bi bi-clipboard-check-fill"></i>
                        View Assigned Jobs
                    </li>
                    <li>
                        <i class="bi bi-arrow-repeat"></i>
                        Update Job Status
                    </li>
                    <li>
                        <i class="bi bi-graph-up"></i>
                        View Production Work
                    </li>
                    <li>
                        <i class="bi bi-shield-check"></i>
                        Mark Jobs Completed
                    </li>
                </ul>

                <a href="WorkerLogin.jsp" class="login-link">
                    <span>
                        <i class="bi bi-box-arrow-in-right me-2"></i>
                        Worker Login
                    </span>
                    <i class="bi bi-arrow-right"></i>
                </a>

            </article>

        </div>

    </section>

    <!-- PROJECT FEATURES -->
    <section class="features-section">

        <div class="features-grid">

            <div class="feature-box">
                <div class="feature-box-icon">
                    <i class="bi bi-tools"></i>
                </div>
                <div>
                    <h3>Tool Management</h3>
                    <p>Manage tools and equipment.</p>
                </div>
            </div>

            <div class="feature-box">
                <div class="feature-box-icon">
                    <i class="bi bi-clipboard-data-fill"></i>
                </div>
                <div>
                    <h3>Job Order Management</h3>
                    <p>Create, assign and track job orders.</p>
                </div>
            </div>

            <div class="feature-box">
                <div class="feature-box-icon">
                    <i class="bi bi-cpu-fill"></i>
                </div>
                <div>
                    <h3>Machine Management</h3>
                    <p>Maintain machines and tools.</p>
                </div>
            </div>

            <div class="feature-box">
                <div class="feature-box-icon">
                    <i class="bi bi-bar-chart-line-fill"></i>
                </div>
                <div>
                    <h3>Reports & Analytics</h3>
                    <p>Track progress and generate reports.</p>
                </div>
            </div>

        </div>

    </section>

    <!-- FOOTER -->
    <footer class="footer">
        <div class="footer-title">
            &copy; 2026 Smart Tool Room &amp; Production Management System
            &nbsp; | &nbsp;
            Smart Manufacturing • Better Productivity
        </div>
        <div class="footer-subtitle">
            Tool Management • Job Order Tracking • Machine Management
        </div>
    </footer>

</div>

</body>
</html>
