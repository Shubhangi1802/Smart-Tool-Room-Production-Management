<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Login | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>
* {
    box-sizing: border-box;
    font-family: "Segoe UI", Arial, sans-serif;
}

:root {
    --blue: #0866e8;
    --blue-dark: #073b91;
    --blue-bright: #2196ff;
    --text: #17213f;
    --muted: #7c8ba9;
}

body {
    min-height: 100vh;
    margin: 0;
    padding: 24px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--text);

    background:
        radial-gradient(circle at 5% 5%, #d5e7ff 0, transparent 30%),
        radial-gradient(circle at 95% 95%, #dceaff 0, transparent 30%),
        #f4f7ff;
}

/* MAIN CONTAINER */

.login-container {
    width: 100%;
    max-width: 1200px;
    min-height: 650px;

    display: grid;
    grid-template-columns: 1fr 1fr;

    background: white;
    border-radius: 24px;
    overflow: hidden;

    box-shadow: 0 25px 65px rgba(24, 75, 160, .19);
}

/* LEFT IMAGE PANEL */

.left-section {
    position: relative;
    isolation: isolate;
    min-width: 0;
    min-height: 650px;
    overflow: hidden;
    color: white;
    background: var(--blue-dark);
}

.hero-image {
    position: absolute;
    inset: 0;
    z-index: -2;

    width: 100%;
    height: 100%;

    object-fit: cover;
    object-position: 60% center;
}

.hero-overlay {
    position: absolute;
    inset: 0;
    z-index: -1;
    pointer-events: none;

    background: linear-gradient(
        145deg,
        rgba(3, 40, 111, .91) 0%,
        rgba(0, 92, 210, .77) 52%,
        rgba(16, 139, 246, .60) 100%
    );
}

.left-content {
    position: relative;
    z-index: 1;
    min-height: 650px;
    padding: 35px;

    display: flex;
    flex-direction: column;
}

.brand {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-bottom: 38px;
}

.brand-icon {
    font-size: 36px;
}

.brand-title {
    font-size: 20px;
    font-weight: 900;
    letter-spacing: .3px;
}

.brand-subtitle {
    margin-top: 4px;
    color: #dceaff;
    font-size: 12px;
}

.portal-icon {
    width: 72px;
    height: 72px;
    margin-bottom: 21px;

    display: grid;
    place-items: center;

    border: 1px solid rgba(255,255,255,.45);
    border-radius: 21px;
    background: rgba(255,255,255,.16);
    font-size: 32px;
}

.left-section h1 {
    margin: 0 0 17px;
    font-size: clamp(35px, 4vw, 49px);
    line-height: 1.08;
    font-weight: 900;
    color: white;
}

.left-section h1 span {
    display: block;
    color: #a9d5ff;
}

.heading-line {
    width: 55px;
    height: 5px;
    margin-bottom: 21px;
    border-radius: 5px;
    background: #b6dcff;
}

.description {
    max-width: 390px;
    margin-bottom: 23px;
    font-size: 14px;
    line-height: 1.85;
    color: #f3f8ff;
}

.features {
    margin-top: auto;
    max-width: 420px;
}

.feature {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-top: 17px;
}

.feature-icon {
    width: 45px;
    height: 45px;
    flex-shrink: 0;

    display: grid;
    place-items: center;

    border: 1px solid rgba(255,255,255,.5);
    border-radius: 14px;
    background: rgba(255,255,255,.16);

    font-size: 18px;
}

.feature-title {
    font-size: 13px;
    font-weight: 800;
}

.feature-text {
    margin-top: 4px;
    color: #e4f1ff;
    font-size: 12px;
    line-height: 1.5;
}

/* RIGHT LOGIN PANEL */

.right-section {
    min-width: 0;
    padding: 38px 48px;

    display: flex;
    align-items: center;
    justify-content: center;

    background:
        radial-gradient(circle at 100% 0, #e8f2ff 0, transparent 28%),
        #fff;
}

.login-card {
    width: 100%;
    max-width: 410px;
    margin: auto;
}

.customer-icon {
    width: 76px;
    height: 76px;
    margin: 0 auto 19px;

    display: grid;
    place-items: center;

    border-radius: 50%;
    color: var(--blue);
    background: #e4f0ff;

    font-size: 32px;
}

.login-title {
    text-align: center;
    margin-bottom: 9px;
    color: #182342;
    font-size: clamp(25px, 2.5vw, 31px);
    font-weight: 900;
}

.login-title span {
    color: var(--blue);
}

.login-subtitle {
    margin-bottom: 28px;
    color: var(--muted);
    text-align: center;
    font-size: 13px;
    line-height: 1.7;
}

/* ALERT MESSAGE */

#loginMessage {
    display: none;
    margin-bottom: 17px;
    padding: 12px 14px;
    border-radius: 10px;
    font-size: 13px;
    line-height: 1.6;
    overflow-wrap: anywhere;
}

#loginMessage.error {
    display: block;
    color: #a32135;
    background: #fff0f1;
    border: 1px solid #ffd1d5;
}

#loginMessage.success {
    display: block;
    color: #17603d;
    background: #edfaf2;
    border: 1px solid #c9ecd6;
}

#loginMessage.info {
    display: block;
    color: #174e9e;
    background: #edf5ff;
    border: 1px solid #cbdfff;
}

/* INPUTS */

.input-group-custom {
    position: relative;
    margin-bottom: 20px;
}

.input-group-custom .input-icon {
    position: absolute;
    left: 16px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--blue);
    font-size: 17px;
    pointer-events: none;
}

.input-group-custom input {
    width: 100%;
    height: 52px;

    border: 1px solid #d3e2ff;
    border-radius: 12px;
    padding: 0 48px;

    outline: none;
    color: #1c2b4b;
    background: #f3f7ff;
    font-size: 14px;
    transition: .2s;
}

.input-group-custom input:focus {
    border-color: #368cff;
    background: white;
    box-shadow: 0 0 0 4px rgba(8,102,232,.10);
}

.input-group-custom input::placeholder {
    color: #8c9cba;
}

.password-eye {
    position: absolute;
    right: 13px;
    top: 50%;
    transform: translateY(-50%);

    width: 34px;
    height: 34px;

    display: grid;
    place-items: center;

    border: 0;
    border-radius: 8px;
    background: transparent;
    color: #7185a5;
    cursor: pointer;
    font-size: 18px;
}

.password-eye:hover {
    color: var(--blue);
    background: #e3efff;
}

/* REMEMBER USERNAME */

.login-options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;

    margin: 3px 0 23px;
    font-size: 12px;
}

.remember-label {
    display: flex;
    align-items: center;
    gap: 7px;
    color: #7785a1;
    cursor: pointer;
}

.remember-label input {
    width: 15px;
    height: 15px;
    accent-color: var(--blue);
}

.forgot-link {
    color: var(--blue);
    font-weight: 750;
    text-decoration: none;
}

.forgot-link:hover {
    text-decoration: underline;
}

/* LOGIN BUTTON */

.login-btn {
    width: 100%;
    min-height: 53px;
    border: 0;
    border-radius: 12px;

    color: white;
    font-size: 14px;
    font-weight: 850;
    letter-spacing: .3px;

    background: linear-gradient(110deg, #0758d7, #2196ff);
    box-shadow: 0 8px 20px rgba(8,102,232,.23);

    transition: .2s;
    cursor: pointer;
}

.login-btn:hover {
    background: linear-gradient(110deg, #0645b0, #087fe9);
    transform: translateY(-1px);
}

.login-btn:disabled {
    opacity: .65;
    cursor: wait;
    transform: none;
}

/* FOOTER LINKS */

.secure-note {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 8px;
    margin-top: 19px;
    color: #7e8ba5;
    font-size: 12px;
}

.secure-note i {
    color: var(--blue);
}

.separator {
    display: flex;
    align-items: center;
    gap: 14px;
    margin: 24px 0 16px;
    color: #8b99b3;
    font-size: 12px;
}

.separator::before,
.separator::after {
    content: "";
    flex: 1;
    height: 1px;
    background: #e3eaf6;
}

.register-prompt {
    margin: 0 0 14px;
    text-align: center;
    color: var(--muted);
    font-size: 13px;
}

.register-prompt a {
    margin-left: 5px;
    color: var(--blue);
    font-weight: 850;
    text-decoration: none;
}

.register-prompt a:hover {
    text-decoration: underline;
}

.home-btn {
    width: 100%;
    min-height: 47px;
    margin-top: 10px;
    padding: 10px 15px;

    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;

    border: 1.5px solid #3b8fff;
    border-radius: 11px;
    color: var(--blue);
    background: #f3f8ff;

    font-size: 13px;
    font-weight: 800;
    text-decoration: none;
    transition: .2s;
}

.home-btn:hover {
    color: white;
    background: linear-gradient(110deg, #0758d7, #2196ff);
    transform: translateY(-1px);
}

.login-footer {
    margin-top: 17px;
    text-align: center;
    color: #909db4;
    font-size: 11px;
    line-height: 1.8;
}

.login-footer strong {
    display: block;
    color: var(--blue);
    font-size: 13px;
}

/* RESPONSIVE */

@media (max-width: 900px) {
    body {
        padding: 16px;
    }

    .login-container {
        max-width: 600px;
        grid-template-columns: 1fr;
    }

    .left-section,
    .left-content {
        min-height: auto;
    }

    .left-content {
        padding: 29px;
    }

    .brand {
        margin-bottom: 28px;
    }

    .left-section h1 {
        font-size: 38px;
    }

    .features {
        margin-top: 12px;
    }

    .right-section {
        padding: 35px 28px;
    }
}

@media (max-width: 480px) {
    body {
        padding: 9px;
    }

    .login-container {
        border-radius: 16px;
    }

    .left-content {
        padding: 23px 20px;
    }

    .brand-title {
        font-size: 17px;
    }

    .brand-icon {
        font-size: 29px;
    }

    .left-section h1 {
        font-size: 34px;
    }

    .description {
        font-size: 13px;
    }

    .right-section {
        padding: 29px 20px;
    }

    .login-title {
        font-size: 25px;
    }

    .login-options {
        font-size: 11px;
    }
}
</style>
</head>

<body>

<div class="login-container">

    <!-- LEFT SIDE: INDUSTRIAL BACKGROUND -->
    <section class="left-section">

        <img
            src="images/customer-industrial-bg.png"
            class="hero-image"
            alt="Engineer working inside a CNC manufacturing workshop"
            onerror="this.style.display='none';">

        <div class="hero-overlay"></div>

        <div class="left-content">

            <div class="brand">
                <div class="brand-icon">
                    <i class="bi bi-gear-wide-connected"></i>
                </div>

                <div>
                    <div class="brand-title">SMART TOOL ROOM</div>
                    <div class="brand-subtitle">
                        Production Management System
                    </div>
                </div>
            </div>

            <div class="portal-icon">
                <i class="bi bi-people-fill"></i>
            </div>

            <h1>
                Customer
                <span>Portal</span>
            </h1>

            <div class="heading-line"></div>

            <p class="description">
                Welcome to Smart Tool Room &amp; Production Management
                System. Log in to place production orders, track job
                progress and access your invoices.
            </p>

            <div class="features">

                <div class="feature">
                    <div class="feature-icon">
                        <i class="bi bi-file-earmark-plus"></i>
                    </div>

                    <div>
                        <div class="feature-title">
                            Place Job Orders
                        </div>
                        <div class="feature-text">
                            Submit your production requirements.
                        </div>
                    </div>
                </div>

                <div class="feature">
                    <div class="feature-icon">
                        <i class="bi bi-graph-up-arrow"></i>
                    </div>

                    <div>
                        <div class="feature-title">
                            Track Order Status
                        </div>
                        <div class="feature-text">
                            Monitor your job progress and updates.
                        </div>
                    </div>
                </div>

                <div class="feature">
                    <div class="feature-icon">
                        <i class="bi bi-receipt"></i>
                    </div>

                    <div>
                        <div class="feature-title">
                            Invoices &amp; Payments
                        </div>
                        <div class="feature-text">
                            Review invoice and payment details.
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- RIGHT SIDE: LOGIN FORM -->
    <section class="right-section">

        <div class="login-card">

            <div class="customer-icon">
                <i class="bi bi-person-fill"></i>
            </div>

            <h2 class="login-title">
                Welcome <span>Back!</span>
            </h2>

            <p class="login-subtitle">
                Please log in to your customer account.
            </p>

            <div id="loginMessage" role="alert"></div>

            <form id="customerLoginForm" autocomplete="on">

                <div class="input-group-custom">
                    <i class="bi bi-person-fill input-icon"></i>

                    <input
                        type="text"
                        id="username"
                        name="username"
                        placeholder="Customer Username"
                        autocomplete="username"
                        required>
                </div>

                <div class="input-group-custom">
                    <i class="bi bi-lock-fill input-icon"></i>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="Enter Password"
                        autocomplete="current-password"
                        required>

                    <button
                        type="button"
                        class="password-eye"
                        id="togglePassword"
                        aria-label="Show password">
                        <i class="bi bi-eye" id="eyeIcon"></i>
                    </button>
                </div>

                <div class="login-options">
                    <label class="remember-label">
                        <input type="checkbox" id="rememberUsername">
                        <span>Remember username</span>
                    </label>

                    <a href="#" id="forgotPassword" class="forgot-link">
                        Forgot Password?
                    </a>
                </div>

                <button
                    type="submit"
                    class="login-btn"
                    id="loginButton">

                    <i class="bi bi-box-arrow-in-right me-2"></i>
                    <span id="buttonText">CUSTOMER LOGIN</span>
                    <i class="bi bi-arrow-right ms-2"></i>
                </button>

            </form>

            <div class="secure-note">
                <i class="bi bi-shield-lock-fill"></i>
                Secure Customer Login
            </div>

            <div class="separator">OR</div>

            <p class="register-prompt">
                Don't have an account?
                <a href="Register.jsp">Register here</a>
            </p>

            <div class="login-footer">
                Smart Tool Room &amp; Production Management System
                <strong>Customer Portal</strong>
            </div>

            <a href="Index.jsp" class="home-btn">
                <i class="bi bi-house-door-fill"></i>
                <span>Back to Home</span>
                <i class="bi bi-arrow-right"></i>
            </a>

        </div>
    </section>

</div>

<script>
"use strict";

/* Keep this endpoint aligned with the existing backend UserController */
const CUSTOMER_LOGIN_URL = "http://localhost:8082/user/login";
const LOGOUT_URL = "http://localhost:8082/user/logout";

const loginForm = document.getElementById("customerLoginForm");
const usernameInput = document.getElementById("username");
const passwordInput = document.getElementById("password");
const rememberCheckbox = document.getElementById("rememberUsername");

const loginButton = document.getElementById("loginButton");
const buttonText = document.getElementById("buttonText");
const loginMessage = document.getElementById("loginMessage");

/* Message display */
function showMessage(text, type) {
    loginMessage.textContent = text;
    loginMessage.className = type;
    loginMessage.style.display = "block";
}

function clearMessage() {
    loginMessage.textContent = "";
    loginMessage.className = "";
    loginMessage.style.display = "none";
}

/* Show / hide password */
document.getElementById("togglePassword")
    .addEventListener("click", function () {

        const show = passwordInput.type === "password";

        passwordInput.type = show ? "text" : "password";

        const icon = document.getElementById("eyeIcon");

        icon.classList.toggle("bi-eye", !show);
        icon.classList.toggle("bi-eye-slash", show);

        this.setAttribute(
            "aria-label",
            show ? "Hide password" : "Show password"
        );
    });

/* Restore saved username */
try {
    const savedUsername =
        localStorage.getItem("smartToolRoomCustomerUsername");

    if (savedUsername) {
        usernameInput.value = savedUsername;
        rememberCheckbox.checked = true;
    }
} catch (error) {
    console.warn("Local storage unavailable.", error);
}

/* Forgot password information */
document.getElementById("forgotPassword")
    .addEventListener("click", function (event) {

        event.preventDefault();

        showMessage(
            "Please contact your system administrator to reset your password.",
            "info"
        );
    });

/* Customer login */
loginForm.addEventListener("submit", async function (event) {

    event.preventDefault();
    clearMessage();

    const username = usernameInput.value.trim();
    const password = passwordInput.value;

    if (!username || !password) {
        showMessage(
            "Please enter your username and password.",
            "error"
        );
        return;
    }

    loginButton.disabled = true;
    buttonText.textContent = "SIGNING IN...";

    showMessage("Verifying customer credentials...", "info");

    try {
        const response = await fetch(CUSTOMER_LOGIN_URL, {
            method: "POST",
            credentials: "include",
            headers: {
                "Content-Type": "application/json",
                "Accept": "application/json"
            },
            body: JSON.stringify({
                username: username,
                password: password
            })
        });

        const responseText = await response.text();
        let data = {};

        if (responseText.trim() !== "") {
            try {
                data = JSON.parse(responseText);
            } catch (parseError) {
                throw new Error(
                    "Invalid server response. Check the backend login API."
                );
            }
        }

        if (!response.ok || data.success !== true) {
            throw new Error(
                data.message || "Login failed. Check your credentials."
            );
        }

        const customer = data.user || data;
        const role = String(customer.role || "")
            .trim()
            .toUpperCase();

        if (role !== "CUSTOMER") {
            /*
             * Clear a session created for the wrong portal role.
             */
            try {
                await fetch(LOGOUT_URL, {
                    method: "POST",
                    credentials: "include",
                    headers: {
                        "Accept": "application/json"
                    }
                });
            } catch (logoutError) {
                console.warn("Unable to clear the wrong-role session.");
            }

            throw new Error(
                "Access denied. Please use a valid Customer account."
            );
        }

        try {
            if (rememberCheckbox.checked) {
                localStorage.setItem(
                    "smartToolRoomCustomerUsername",
                    username
                );
            } else {
                localStorage.removeItem(
                    "smartToolRoomCustomerUsername"
                );
            }
        } catch (storageError) {
            console.warn("Unable to save username preference.");
        }

        showMessage(
            "Login successful! Opening Customer Dashboard...",
            "success"
        );

        window.location.href = "CustomerDashboard.jsp";

    } catch (error) {
        console.error("Customer Login Error:", error);

        showMessage(
            error.message || "Login failed. Please try again.",
            "error"
        );

        loginButton.disabled = false;
        buttonText.textContent = "CUSTOMER LOGIN";
    }
});
</script>

</body>
</html>