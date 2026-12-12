<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Profile | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
      rel="stylesheet">

<style>
:root {
    --blue: #0866e8;
    --blue2: #2d95ff;
    --navy: #08377f;
    --ink: #172947;
    --muted: #7182a0;
    --border: #dce7f7;
    --surface: rgba(255,255,255,.94);
}

* {
    box-sizing: border-box;
}

html {
    min-height: 100%;
    scroll-behavior: smooth;
}

body {
    margin: 0;
    min-height: 100vh;
    font-family: "Inter", "Segoe UI", Arial, sans-serif;
    color: var(--ink);

    /* Industrial background image */
    background-color: #dbeaff;
    background-image:
        linear-gradient(
            115deg,
            rgba(232,242,255,.48),
            rgba(240,247,255,.34) 50%,
            rgba(220,237,255,.48)
        ),
        url("images/customer-profile-bg.png");

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    background-attachment: fixed;
}

/* SIDEBAR */

.sidebar {
    position: fixed;
    inset: 0 auto 0 0;
    z-index: 10;

    width: 235px;
    padding: 22px 13px;

    display: flex;
    flex-direction: column;

    color: #fff;
    background: linear-gradient(
        180deg,
        #083f9b 0%,
        #0757c8 65%,
        #07367e 100%
    );

    box-shadow: 5px 0 25px rgba(16,54,116,.16);
    overflow-y: auto;
}

.brand {
    display: flex;
    align-items: center;
    gap: 11px;
    padding: 2px 8px 22px;
    border-bottom: 1px solid rgba(255,255,255,.2);
}

.brand-icon {
    width: 43px;
    height: 43px;
    border-radius: 13px;

    display: grid;
    place-items: center;
    flex-shrink: 0;

    font-size: 22px;
    background: rgba(255,255,255,.17);
    border: 1px solid rgba(255,255,255,.12);
}

.brand-title {
    font-size: 14px;
    font-weight: 800;
    line-height: 1.35;
    letter-spacing: .2px;
}

.brand-subtitle {
    margin-top: 4px;
    color: #d8e8ff;
    font-size: 9px;
    letter-spacing: .7px;
}

.customer-badge {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 20px 8px;
    border-bottom: 1px solid rgba(255,255,255,.17);
    overflow-wrap: anywhere;
}

.avatar {
    width: 43px;
    height: 43px;
    border-radius: 50%;

    display: grid;
    place-items: center;
    flex-shrink: 0;

    color: var(--blue);
    background: #fff;
    font-size: 21px;
    box-shadow: 0 4px 12px rgba(0,0,0,.1);
}

.customer-name {
    font-size: 12px;
    font-weight: 800;
}

.customer-role {
    font-size: 10px;
    margin-top: 4px;
    color: #d8e8ff;
}

.menu-label {
    margin: 20px 10px 8px;
    font-size: 9px;
    font-weight: 800;
    letter-spacing: 1.1px;
    color: #bfdbff;
}

.menu a,
.logout a {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    margin: 0 0 5px;
    border-radius: 10px;

    text-decoration: none;
    color: #ecf4ff;
    font-size: 12px;
    font-weight: 600;
    transition: .2s;
}

.menu a i,
.logout a i {
    width: 18px;
    text-align: center;
    font-size: 16px;
}

.menu a:hover,
.logout a:hover {
    background: rgba(255,255,255,.15);
    transform: translateX(2px);
}

.menu a.active {
    color: #0758c7;
    background: #fff;
    font-weight: 800;
    box-shadow: 0 5px 14px rgba(0,0,0,.1);
}

.logout {
    margin-top: auto;
    padding-top: 16px;
    border-top: 1px solid rgba(255,255,255,.17);
}

.sidebar-foot {
    font-size: 9px;
    color: #d3e4ff;
    line-height: 1.75;
    padding: 13px 8px 0;
}

/* MAIN LAYOUT */

.main {
    margin-left: 235px;
    min-height: 100vh;
}

.topbar {
    min-height: 77px;
    padding: 15px 28px;

    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 14px;

    background: rgba(255,255,255,.85);
    backdrop-filter: blur(14px);
    border-bottom: 1px solid rgba(213,228,249,.9);
}

.page-heading h1 {
    margin: 0;
    font-size: 21px;
    font-weight: 800;
    letter-spacing: -.4px;
}

.page-heading p {
    margin: 5px 0 0;
    color: var(--muted);
    font-size: 11px;
}

.top-actions {
    display: flex;
    align-items: center;
    gap: 10px;
}

.date-pill {
    padding: 9px 12px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: rgba(255,255,255,.9);
    color: #536a8d;
    font-size: 10px;
    white-space: nowrap;
}

.refresh-button {
    width: 39px;
    height: 39px;
    border: 0;
    border-radius: 11px;

    background: linear-gradient(125deg,var(--blue),var(--blue2));
    color: #fff;
    font-size: 17px;
    cursor: pointer;

    box-shadow: 0 5px 13px rgba(8,102,232,.19);
}

.refresh-button:hover {
    filter: brightness(.95);
}

.refresh-button:disabled {
    opacity: .6;
    cursor: wait;
}

.content {
    padding: 23px 27px 32px;
    max-width: 1450px;
    margin: 0 auto;
}

/* HERO BANNER */

.hero {
    position: relative;
    isolation: isolate;
    overflow: hidden;

    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;

    padding: 27px 28px;
    margin-bottom: 22px;

    border: 1px solid rgba(255,255,255,.55);
    border-radius: 17px;
    color: #fff;

    /* Image visible through a softer blue overlay */
    background-color: #0756b9;
    background-image:
        linear-gradient(
            100deg,
            rgba(5,54,137,.82),
            rgba(8,102,232,.67) 60%,
            rgba(45,149,255,.56)
        ),
        url("images/customer-profile-bg.png");

    background-size: cover;
    background-position: center 45%;
    background-repeat: no-repeat;

    box-shadow: 0 10px 25px rgba(8,102,232,.17);
}

.hero-copy {
    position: relative;
    z-index: 1;
}

.hero-kicker {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    margin-bottom: 8px;

    color: #d8eaff;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: .8px;
}

.hero h2 {
    margin: 0 0 8px;
    font-size: clamp(23px,2.5vw,30px);
    font-weight: 800;
    letter-spacing: -.6px;
    overflow-wrap: anywhere;
}

.hero p {
    margin: 0;
    color: #f0f6ff;
    font-size: 12px;
    line-height: 1.7;
    max-width: 620px;
}

.hero-gear {
    position: relative;
    z-index: 1;
    margin-right: 22px;
    font-size: 55px;
    color: rgba(255,255,255,.48);
}

/* ERRORS AND LOADING */

.error-box {
    display: none;
    margin-bottom: 17px;
    padding: 13px 15px;

    border: 1px solid #fecdd3;
    border-radius: 11px;
    color: #9f1239;
    background: rgba(255,241,242,.97);

    font-size: 12px;
    line-height: 1.6;
    overflow-wrap: anywhere;
}

.error-box.show {
    display: block;
}

.loading {
    padding: 35px;
    text-align: center;
    color: var(--blue);
    font-size: 13px;
}

.loading i {
    font-size: 27px;
    margin-bottom: 10px;
}

/* PROFILE CARD */

.profile-card {
    overflow: hidden;
    border: 1px solid rgba(255,255,255,.88);
    border-radius: 18px;

    background: rgba(255,255,255,.90);
    backdrop-filter: blur(14px);

    box-shadow: 0 12px 32px rgba(31,70,128,.13);
}

/* PROFILE IMAGE BANNER */

.profile-banner {
    position: relative;
    isolation: isolate;
    overflow: hidden;

    display: flex;
    align-items: center;
    gap: 20px;

    padding: 27px;

    color: #fff;
    background-color: #0756b9;

    /* Reduced opacity so that the industrial photo is visible */
    background-image:
        linear-gradient(
            100deg,
            rgba(5,55,139,.75),
            rgba(8,102,232,.63),
            rgba(45,149,255,.52)
        ),
        url("images/customer-profile-bg.png");

    background-size: cover;
    background-position: center 42%;
    background-repeat: no-repeat;
}

.profile-banner::after {
    content: "";
    position: absolute;
    z-index: -1;
    right: -38px;
    top: -102px;

    width: 220px;
    height: 220px;

    border: 25px solid rgba(255,255,255,.17);
    border-radius: 50%;
    pointer-events: none;
}

.profile-photo {
    width: 80px;
    height: 80px;
    display: grid;
    place-items: center;
    flex-shrink: 0;

    border: 2px solid rgba(255,255,255,.75);
    border-radius: 22px;
    background: rgba(255,255,255,.2);
    backdrop-filter: blur(7px);

    font-size: 35px;
    box-shadow: 0 8px 20px rgba(0,0,0,.13);
}

.profile-banner-copy {
    position: relative;
    z-index: 1;
    min-width: 0;
}

.profile-banner h2 {
    margin: 0 0 7px;
    font-size: 23px;
    font-weight: 800;
    overflow-wrap: anywhere;
}

.profile-banner p {
    margin: 0;
    color: #edf5ff;
    font-size: 12px;
}

.role-chip {
    display: inline-flex;
    align-items: center;
    gap: 6px;

    margin-top: 12px;
    padding: 7px 11px;

    border: 1px solid rgba(255,255,255,.4);
    border-radius: 30px;
    background: rgba(255,255,255,.17);

    font-size: 10px;
    font-weight: 800;
    letter-spacing: .3px;
}

/* CUSTOMER INFORMATION */

.profile-body {
    padding: 25px 27px 28px;
}

.section-heading {
    display: flex;
    align-items: center;
    gap: 10px;

    margin-bottom: 18px;
    padding-bottom: 14px;

    border-bottom: 1px solid #e5edf9;
}

.section-icon {
    width: 39px;
    height: 39px;
    display: grid;
    place-items: center;
    flex-shrink: 0;

    border-radius: 11px;
    color: var(--blue);
    background: #e7f1ff;
    font-size: 18px;
}

.section-heading h3 {
    margin: 0;
    font-size: 15px;
    font-weight: 800;
}

.section-heading p {
    margin: 4px 0 0;
    color: var(--muted);
    font-size: 10px;
}

.detail-grid {
    display: grid;
    grid-template-columns: repeat(2,minmax(0,1fr));
    gap: 13px;
}

.detail-box {
    display: flex;
    align-items: flex-start;
    gap: 13px;
    min-width: 0;

    padding: 16px;

    border: 1px solid rgba(220,231,247,.98);
    border-radius: 13px;
    background: rgba(248,251,255,.90);

    transition: transform .2s, border-color .2s, box-shadow .2s;
}

.detail-box:hover {
    transform: translateY(-2px);
    border-color: #bdd8ff;
    box-shadow: 0 8px 19px rgba(33,96,174,.09);
}

.detail-icon {
    width: 41px;
    height: 41px;
    flex-shrink: 0;

    display: grid;
    place-items: center;

    border-radius: 11px;
    color: var(--blue);
    background: #e6f0ff;
    font-size: 17px;
}

.detail-copy {
    min-width: 0;
    padding-top: 2px;
}

.detail-label {
    margin-bottom: 6px;
    color: #7586a3;
    font-size: 10px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: .5px;
}

.detail-value {
    color: #1d3151;
    font-size: 13px;
    font-weight: 700;
    line-height: 1.6;
    overflow-wrap: anywhere;
}

.status-dot {
    display: inline-block;
    width: 7px;
    height: 7px;
    margin-right: 6px;
    border-radius: 50%;
    background: #13a767;
}

.profile-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;

    margin-top: 21px;
    padding-top: 18px;
    border-top: 1px solid #e8eef8;
}

.secure-note {
    color: #8493ad;
    font-size: 10px;
    line-height: 1.6;
}

.secure-note i {
    color: #128858;
    margin-right: 5px;
}

.back-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;

    padding: 11px 15px;

    border: 1px solid #c8ddff;
    border-radius: 10px;

    color: var(--blue);
    background: #f4f8ff;
    text-decoration: none;
    font-size: 11px;
    font-weight: 800;
    white-space: nowrap;
    transition: .2s;
}

.back-button:hover {
    color: #fff;
    background: var(--blue);
    border-color: var(--blue);
}

.page-footer {
    text-align: center;
    padding: 20px 0 5px;
    color: #7184a3;
    font-size: 9px;
}

/* TABLET */

@media(max-width:1000px) {
    .sidebar {
        width: 205px;
    }

    .main {
        margin-left: 205px;
    }

    .content {
        padding: 19px;
    }

    .topbar {
        padding: 14px 19px;
    }

    .detail-grid {
        gap: 10px;
    }
}

/* MOBILE */

@media(max-width:720px) {
    .sidebar {
        position: relative;
        inset: auto;
        width: 100%;
        height: auto;
        min-height: 0;
        padding: 12px;
    }

    .brand {
        padding: 0 5px 12px;
    }

    .customer-badge,
    .menu-label,
    .sidebar-foot {
        display: none;
    }

    .menu {
        display: flex;
        flex-wrap: wrap;
        gap: 4px;
        margin-top: 10px;
    }

    .menu a {
        margin: 0;
        padding: 9px 10px;
        font-size: 10px;
        gap: 7px;
    }

    .menu a i {
        width: auto;
    }

    .logout {
        position: static;
        margin-top: 10px;
        padding-top: 8px;
        border-top: 0;
    }

    .logout a {
        margin: 0;
        padding: 9px 10px;
        width: max-content;
    }

    .main {
        margin-left: 0;
    }

    .topbar {
        padding: 14px 15px;
    }

    .content {
        padding: 14px;
    }

    .hero {
        padding: 22px;
        background-position: center;
    }

    .hero-gear {
        display: none;
    }

    .profile-banner {
        padding: 21px;
        background-position: center;
    }

    .profile-body {
        padding: 20px;
    }

    .date-pill {
        display: none;
    }
}

@media(max-width:480px) {
    .detail-grid {
        grid-template-columns: 1fr;
    }

    .profile-banner {
        align-items: flex-start;
        gap: 13px;
    }

    .profile-photo {
        width: 61px;
        height: 61px;
        border-radius: 17px;
        font-size: 26px;
    }

    .profile-banner h2 {
        font-size: 19px;
    }

    .profile-footer {
        align-items: flex-start;
        flex-direction: column;
    }

    .page-heading h1 {
        font-size: 18px;
    }

    .hero {
        padding: 20px;
    }

    .hero h2 {
        font-size: 23px;
    }
}
</style>
</head>

<body>

<!-- SIDEBAR -->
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
            <div class="customer-name" id="sideCustomerName">
                Customer
            </div>
            <div class="customer-role">Customer Account</div>
        </div>
    </div>

    <div class="menu-label">MAIN MENU</div>

    <nav class="menu">
        <a href="CustomerDashboard.jsp">
            <i class="bi bi-grid-1x2-fill"></i>
            Dashboard
        </a>

        <a href="CustomerOrder.jsp">
            <i class="bi bi-bag-check-fill"></i>
            My Orders
        </a>

        <a href="CustomerJobStatus.jsp">
            <i class="bi bi-list-check"></i>
            Job Status
        </a>

        <a href="CustomerInvoice.jsp">
            <i class="bi bi-receipt"></i>
            My Invoices
        </a>

        <a href="CustomerPayment.jsp">
            <i class="bi bi-credit-card-fill"></i>
            Payments
        </a>

        <a href="CustomerProfile.jsp" class="active">
            <i class="bi bi-person-vcard-fill"></i>
            My Profile
        </a>
    </nav>

    <div class="logout">
        <a href="#" onclick="logout(); return false;">
            <i class="bi bi-box-arrow-left"></i>
            Logout
        </a>
    </div>

    <div class="sidebar-foot">
        <i class="bi bi-shield-check"></i>
        Secure Customer Portal
        <br>
        Smart Tool Room Management System
    </div>

</aside>

<!-- MAIN CONTENT -->
<main class="main">

    <header class="topbar">

        <div class="page-heading">
            <h1>My Customer Profile</h1>
            <p>View your account information and contact details.</p>
        </div>

        <div class="top-actions">

            <div class="date-pill">
                <i class="bi bi-calendar3"></i>
                <span id="currentDate"></span>
            </div>

            <button class="refresh-button"
                    type="button"
                    onclick="loadCustomerProfile()"
                    title="Refresh profile"
                    aria-label="Refresh profile">
                <i class="bi bi-arrow-clockwise"></i>
            </button>

        </div>
    </header>

    <div class="content">

        <!-- WELCOME HERO -->
        <section class="hero">

            <div class="hero-copy">
                <div class="hero-kicker">
                    <i class="bi bi-stars"></i>
                    CUSTOMER PORTAL
                </div>

                <h2 id="heroWelcome">Welcome to your profile</h2>

                <p>
                    Keep your customer information up to date and manage
                    your Smart Tool Room activities from one place.
                </p>
            </div>

            <i class="bi bi-gear-wide-connected hero-gear"></i>

        </section>

        <!-- ERROR MESSAGE -->
        <div id="errorMessage" class="error-box" role="alert"></div>

        <!-- PROFILE CARD -->
        <section class="profile-card">

            <div id="loading" class="loading">
                <div>
                    <i class="bi bi-arrow-repeat"></i>
                </div>
                <div>Loading your profile...</div>
            </div>

            <div id="profileContent" style="display:none;">

                <!-- IMAGE BANNER -->
                <div class="profile-banner">

                    <div class="profile-photo">
                        <i class="bi bi-person-fill"></i>
                    </div>

                    <div class="profile-banner-copy">

                        <h2 id="customerName">Customer Name</h2>

                        <p>Smart Tool Room customer account</p>

                        <span class="role-chip">
                            <i class="bi bi-shield-check"></i>
                            CUSTOMER ACCOUNT
                        </span>

                    </div>
                </div>

                <!-- PROFILE DETAILS -->
                <div class="profile-body">

                    <div class="section-heading">

                        <div class="section-icon">
                            <i class="bi bi-person-lines-fill"></i>
                        </div>

                        <div>
                            <h3>Customer Information</h3>
                            <p>Your registered contact and account details</p>
                        </div>

                    </div>

                    <div class="detail-grid">

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-hash"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Customer ID</div>
                                <div class="detail-value" id="customerId">—</div>
                            </div>
                        </div>

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-person-badge"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Full Name</div>
                                <div class="detail-value" id="fullName">—</div>
                            </div>
                        </div>

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-envelope-fill"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Email Address</div>
                                <div class="detail-value" id="email">—</div>
                            </div>
                        </div>

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-telephone-fill"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Phone Number</div>
                                <div class="detail-value" id="phone">—</div>
                            </div>
                        </div>

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-geo-alt-fill"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Address</div>
                                <div class="detail-value" id="address">—</div>
                            </div>
                        </div>

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-buildings-fill"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Company</div>
                                <div class="detail-value" id="company">—</div>
                            </div>
                        </div>

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-person-check-fill"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Username</div>
                                <div class="detail-value" id="username">—</div>
                            </div>
                        </div>

                        <div class="detail-box">
                            <div class="detail-icon">
                                <i class="bi bi-patch-check-fill"></i>
                            </div>
                            <div class="detail-copy">
                                <div class="detail-label">Account Role</div>
                                <div class="detail-value">
                                    <span class="status-dot"></span>
                                    CUSTOMER
                                </div>
                            </div>
                        </div>

                    </div>

                    <div class="profile-footer">

                        <div class="secure-note">
                            <i class="bi bi-shield-lock-fill"></i>
                            Your profile is displayed from your registered
                            customer record.
                        </div>

                        <a href="CustomerDashboard.jsp" class="back-button">
                            <i class="bi bi-arrow-left"></i>
                            Back to Dashboard
                        </a>

                    </div>

                </div>
            </div>

        </section>

        <footer class="page-footer">
            © 2026 Smart Tool Room &amp; Production Management System
            · Smart Manufacturing · Better Productivity
        </footer>

    </div>
</main>

<script>
"use strict";

const API_BASE_URL = "http://localhost:8082";

document.getElementById("currentDate").textContent =
    new Date().toLocaleDateString("en-IN", {
        day: "2-digit",
        month: "short",
        year: "numeric"
    });

function displayValue(...values) {
    for (const value of values) {
        if (
            value !== null &&
            value !== undefined &&
            String(value).trim() !== ""
        ) {
            return String(value);
        }
    }

    return "Not available";
}

function setProfileValue(id, value) {
    document.getElementById(id).textContent = displayValue(value);
}

function showProfileError(message) {
    const box = document.getElementById("errorMessage");
    box.textContent = message;
    box.classList.add("show");
}

function clearProfileError() {
    const box = document.getElementById("errorMessage");
    box.textContent = "";
    box.classList.remove("show");
}

async function loadCustomerProfile() {

    clearProfileError();

    document.getElementById("loading").style.display = "block";
    document.getElementById("profileContent").style.display = "none";

    try {
        const userId = sessionStorage.getItem("customerUserId");

        if (!userId) {
            window.location.replace("CustomerLogin.jsp");
            return;
        }

        const response = await fetch(
            API_BASE_URL + "/customer/user/" +
            encodeURIComponent(userId),
            {
                method: "GET",
                credentials: "include",
                cache: "no-store",
                headers: {
                    "Accept": "application/json"
                }
            }
        );

        if (response.status === 401 || response.status === 403) {
            window.location.replace("CustomerLogin.jsp");
            return;
        }

        if (!response.ok) {
            throw new Error(
                "Unable to load customer profile (HTTP " +
                response.status + ")."
            );
        }

        const result = await response.json();

        if (result && result.success === false) {
            throw new Error(
                result.message || "Customer profile was not found."
            );
        }

        const customer =
            result &&
            result.customer &&
            typeof result.customer === "object"
                ? result.customer
                : result;

        const firstName =
            customer.first_name ??
            customer.firstName ??
            "";

        const lastName =
            customer.last_name ??
            customer.lastName ??
            "";

        const fullName =
            customer.name ??
            customer.customer_name ??
            customer.customerName ??
            (firstName + " " + lastName).trim();

        const customerId =
            customer.customer_id ??
            customer.customerId;

        const email =
            customer.email ??
            customer.email_id ??
            customer.emailId;

        const phone =
            customer.phone ??
            customer.mobile ??
            customer.mobile_no ??
            customer.mobileNumber;

        const address =
            customer.address ??
            customer.customer_address;

        const company =
            customer.company ??
            customer.company_name ??
            customer.companyName;

        const accountName = displayValue(
            fullName,
            customer.username,
            sessionStorage.getItem("customerUsername"),
            "Customer"
        );

        setProfileValue("customerId", customerId);
        setProfileValue("fullName", fullName);
        setProfileValue("email", email);
        setProfileValue("phone", phone);
        setProfileValue("address", address);
        setProfileValue("company", company);

        setProfileValue(
            "username",
            customer.username ??
            customer.user_name ??
            sessionStorage.getItem("customerUsername")
        );

        document.getElementById("customerName").textContent =
            accountName;

        document.getElementById("sideCustomerName").textContent =
            accountName;

        document.getElementById("heroWelcome").textContent =
            "Welcome back, " + accountName + "!";

        document.getElementById("loading").style.display = "none";
        document.getElementById("profileContent").style.display = "block";

    } catch (error) {
        console.error("Customer profile loading error:", error);

        document.getElementById("loading").style.display = "none";

        showProfileError(
            error.message ||
            "Unable to load customer profile. Please try again."
        );
    }
}

async function logout() {
    try {
        await fetch(API_BASE_URL + "/auth/logout", {
            method: "POST",
            credentials: "include",
            headers: {
                "Accept": "application/json"
            }
        });
    } catch (error) {
        console.warn("Logout request failed:", error);
    } finally {
        sessionStorage.clear();
        window.location.replace("CustomerLogin.jsp");
    }
}

document.addEventListener("DOMContentLoaded", loadCustomerProfile);
</script>

</body>
</html>