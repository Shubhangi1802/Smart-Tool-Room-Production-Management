
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Register Account | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
      rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

:root {
    --blue: #096cf0;
    --blue-dark: #073b91;
    --blue-light: #2995ff;
    --purple: #6418d6;
    --ink: #14234a;
    --muted: #7182a4;
    --border: #d5e0fa;
}

body {
    margin: 0;
    min-height: 100vh;
    padding: 22px;

    display: flex;
    align-items: center;
    justify-content: center;

    font-family: "Segoe UI", Arial, sans-serif;
    color: var(--ink);

    background:
        radial-gradient(circle at 5% 5%, #d8e5ff, transparent 28%),
        radial-gradient(circle at 95% 95%, #e4dcff, transparent 28%),
        #f4f7ff;
}

/* MAIN CARD */

.register-shell {
    width: 100%;
    max-width: 1320px;
    min-height: 680px;

    display: grid;
    grid-template-columns: .94fr 1.06fr;

    overflow: hidden;
    background: #fff;
    border: 1px solid rgba(255,255,255,.9);
    border-radius: 24px;

    box-shadow: 0 25px 65px rgba(41,62,139,.17);
}

/* LEFT IMAGE PANEL */

.hero-panel {
    position: relative;
    isolation: isolate;
    min-width: 0;

    display: flex;
    flex-direction: column;
    overflow: hidden;

    padding: 38px;
    color: #fff;
    background-color: #0648a7;

    background-image:
        linear-gradient(
            120deg,
            rgba(3,39,107,.94) 0%,
            rgba(4,70,160,.85) 49%,
            rgba(24,116,235,.58) 100%
        ),
        url("images/registration-industrial-bg.png");

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
}

.hero-panel::before,
.hero-panel::after {
    content: "";
    position: absolute;
    z-index: -1;
    pointer-events: none;

    border: 35px solid rgba(255,255,255,.11);
    border-radius: 50%;
}

.hero-panel::before {
    width: 280px;
    height: 280px;
    top: -135px;
    left: -135px;
}

.hero-panel::after {
    width: 310px;
    height: 310px;
    bottom: -175px;
    right: -155px;
}

.hero-content {
    position: relative;
    z-index: 1;

    min-height: 600px;
    height: 100%;

    display: flex;
    flex-direction: column;
}

.brand {
    display: flex;
    align-items: center;
    gap: 14px;
    margin-bottom: 48px;
}

.brand-icon {
    font-size: 37px;
    color: #fff;
}

.brand-name {
    font-size: 20px;
    font-weight: 900;
    letter-spacing: .25px;
}

.brand-subtitle {
    margin-top: 4px;
    color: #deecff;
    font-size: 12px;
}

.hero-heading {
    font-size: clamp(34px, 3.3vw, 47px);
    font-weight: 900;
    line-height: 1.1;
    letter-spacing: -.5px;
    margin: 0 0 16px;
}

.hero-heading span {
    display: block;
    color: #bcdcff;
}

.heading-line {
    width: 54px;
    height: 5px;
    background: #fff;
    border-radius: 8px;
    margin-bottom: 22px;
}

.hero-description {
    max-width: 390px;
    color: #eef6ff;
    font-size: 14px;
    line-height: 1.8;
    margin-bottom: 24px;
}

.hero-features {
    margin-top: auto;
}

.feature {
    display: flex;
    align-items: center;
    gap: 14px;
    margin-top: 19px;
}

.feature-icon {
    width: 49px;
    height: 49px;
    flex-shrink: 0;

    display: grid;
    place-items: center;

    background: rgba(255,255,255,.15);
    border: 1px solid rgba(255,255,255,.4);
    border-radius: 14px;

    font-size: 19px;
}

.feature-title {
    font-size: 13px;
    font-weight: 800;
}

.feature-description {
    margin-top: 4px;
    font-size: 12px;
    line-height: 1.5;
    color: #e1edff;
}

.security-note {
    display: flex;
    align-items: center;
    gap: 9px;

    padding-top: 24px;
    margin-top: 22px;

    border-top: 1px solid rgba(255,255,255,.25);
    color: #d8e9ff;
    font-size: 11px;
}

/* RIGHT FORM PANEL */

.form-panel {
    min-width: 0;

    display: flex;
    align-items: center;
    justify-content: center;

    padding: 33px 42px;

    background:
        radial-gradient(circle at 100% 0%, #f7f1ff 0, transparent 26%),
        #fff;
}

.form-inner {
    width: 100%;
    max-width: 560px;
}

.form-heading {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 17px;
    margin-bottom: 7px;
}

.heading-icon {
    width: 65px;
    height: 65px;
    flex-shrink: 0;

    display: grid;
    place-items: center;

    border-radius: 50%;
    background: #eee6ff;
    color: var(--purple);
    font-size: 26px;
}

.heading-text h1 {
    margin: 0;
    font-size: clamp(24px, 2.5vw, 31px);
    font-weight: 900;
    color: var(--ink);
}

.heading-text h1 span {
    color: var(--blue);
}

.heading-text p {
    margin: 7px 0 0;
    color: var(--muted);
    font-size: 12px;
    line-height: 1.6;
}

.progress-line {
    height: 5px;
    width: 100%;
    max-width: 315px;
    margin: 17px auto 25px;

    border-radius: 10px;
    background: #e8e9f7;
    overflow: hidden;
}

.progress-line span {
    display: block;
    width: 40%;
    height: 100%;
    border-radius: 10px;
    background: linear-gradient(90deg, var(--purple), #9a4dff);
}

/* FORM GRID */

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 18px 17px;
}

.field {
    min-width: 0;
}

.field label {
    display: flex;
    align-items: center;
    gap: 9px;

    margin: 0 0 9px 4px;
    font-weight: 800;
    color: #152447;
    font-size: 12px;
}

.field label i {
    width: 15px;
    color: #173d85;
    font-size: 14px;
}

.required {
    color: #e34444;
}

.input-wrap {
    height: 52px;
    width: 100%;

    display: flex;
    align-items: center;
    gap: 11px;

    padding: 0 13px;
    border: 1px solid var(--border);
    border-radius: 11px;
    background: #f7f9ff;

    transition: .2s ease;
}

.input-wrap:focus-within {
    border-color: #4489fa;
    background: #fff;
    box-shadow: 0 0 0 3px rgba(34,112,246,.10);
}

.input-wrap > i {
    color: #7185ad;
    font-size: 15px;
    flex-shrink: 0;
}

.input-wrap input,
.input-wrap select {
    min-width: 0;
    width: 100%;
    height: 100%;

    border: 0;
    outline: none;
    background: transparent;

    font-family: inherit;
    font-size: 12px;
    color: #253756;
}

.input-wrap input::placeholder {
    color: #7f8fb0;
}

.input-wrap select {
    cursor: pointer;
}

.password-toggle {
    flex-shrink: 0;
    padding: 5px;

    border: 0;
    background: transparent;
    color: #7185ad;
    cursor: pointer;
}

.password-toggle:hover {
    color: var(--blue);
}

.role-select {
    border-color: #aebaff;
    background: #fff;
}

.role-select select {
    font-weight: 600;
}

.full-width {
    grid-column: 1 / -1;
}

/* STATUS MESSAGE */

#message {
    display: none;
    margin: 15px 0 0;
    padding: 11px 13px;

    border-radius: 10px;
    font-size: 12px;
    line-height: 1.6;
    overflow-wrap: anywhere;
}

#message.error {
    display: block;
    color: #a32337;
    border: 1px solid #ffd0d7;
    background: #fff0f2;
}

#message.success {
    display: block;
    color: #16623f;
    border: 1px solid #c9ecd8;
    background: #edfaf2;
}

#message.info {
    display: block;
    color: #1553a1;
    border: 1px solid #d3e6ff;
    background: #edf5ff;
}

/* BUTTONS */

.register-button {
    width: 100%;
    min-height: 53px;
    margin-top: 22px;

    border: 0;
    border-radius: 11px;

    display: flex;
    align-items: center;
    justify-content: center;
    gap: 12px;

    color: #fff;
    font-size: 14px;
    font-weight: 900;
    cursor: pointer;

    background: linear-gradient(100deg, #075be0, #238eff);
    box-shadow: 0 8px 19px rgba(8,104,235,.20);

    transition: .2s;
}

.register-button:hover {
    filter: brightness(.95);
    transform: translateY(-1px);
}

.register-button:disabled {
    opacity: .65;
    cursor: wait;
    transform: none;
}

.form-divider {
    display: flex;
    align-items: center;
    gap: 15px;

    margin: 19px 0;
    color: #8390ad;
    font-size: 12px;
    font-weight: 700;
}

.form-divider::before,
.form-divider::after {
    content: "";
    flex: 1;
    height: 1px;
    background: #dfe5f8;
}

.signin-text {
    text-align: center;
    color: #7888a8;
    font-size: 13px;
}

.signin-text a {
    margin-left: 5px;
    color: var(--purple);
    font-weight: 850;
    text-decoration: none;
}

.signin-text a:hover {
    text-decoration: underline;
}

.home-button {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;

    min-height: 46px;
    width: 100%;
    margin-top: 16px;

    border: 1.5px solid #8e61ff;
    border-radius: 12px;

    color: var(--purple);
    text-decoration: none;
    font-size: 13px;
    font-weight: 800;
    background: #faf8ff;

    transition: .2s;
}

.home-button:hover {
    color: #fff;
    background: var(--purple);
}

.form-footer {
    text-align: center;
    color: #9aa4bc;
    font-size: 10px;
    margin-top: 15px;
}

/* RESPONSIVE */

@media (max-width: 980px) {
    body {
        padding: 16px;
    }

    .register-shell {
        max-width: 680px;
        grid-template-columns: 1fr;
    }

    .hero-panel {
        min-height: auto;
        background-position: center 40%;
    }

    .hero-content {
        min-height: auto;
    }

    .brand {
        margin-bottom: 28px;
    }

    .hero-features {
        margin-top: 10px;
    }

    .feature {
        margin-top: 12px;
    }

    .form-panel {
        padding: 35px 30px;
    }
}

@media (max-width: 560px) {
    body {
        padding: 8px;
        align-items: flex-start;
    }

    .register-shell {
        border-radius: 16px;
    }

    .hero-panel {
        background-position: 30% center;
    }

    .hero-content {
        padding: 23px 20px;
    }

    .brand {
        margin-bottom: 28px;
    }

    .brand-name {
        font-size: 17px;
    }

    .brand-icon {
        font-size: 29px;
    }

    .hero-heading {
        font-size: 34px;
    }

    .hero-description {
        font-size: 13px;
    }

    .form-panel {
        padding: 27px 19px;
    }

    .form-grid {
        grid-template-columns: 1fr;
        gap: 17px;
    }

    .full-width {
        grid-column: auto;
    }

    .form-heading {
        flex-direction: column;
        text-align: center;
        gap: 12px;
    }

    .heading-text p {
        font-size: 12px;
    }

    .progress-line {
        margin: 18px auto 23px;
    }
}
</style>
</head>

<body>

<div class="register-shell">

    <!-- LEFT: INDUSTRIAL BACKGROUND -->
    <section class="hero-panel">

        <div class="hero-content">

            <div class="brand">
                <div class="brand-icon">
                    <i class="fa-solid fa-gears"></i>
                </div>

                <div>
                    <div class="brand-name">SMART TOOL ROOM</div>
                    <div class="brand-subtitle">
                        Production Management System
                    </div>
                </div>
            </div>

            <h2 class="hero-heading">
                Create Your
                <span>Account</span>
            </h2>

            <div class="heading-line"></div>

            <p class="hero-description">
                Join the production management portal and be part of
                a smarter, more efficient manufacturing process.
            </p>

            <div class="hero-features">

                <div class="feature">
                    <div class="feature-icon">
                        <i class="fa-solid fa-chart-column"></i>
                    </div>
                    <div>
                        <div class="feature-title">Production Tracking</div>
                        <div class="feature-description">
                            Monitor job progress and status in real time.
                        </div>
                    </div>
                </div>

                <div class="feature">
                    <div class="feature-icon">
                        <i class="fa-solid fa-clipboard-list"></i>
                    </div>
                    <div>
                        <div class="feature-title">Job Order Management</div>
                        <div class="feature-description">
                            Create and manage production orders efficiently.
                        </div>
                    </div>
                </div>

                <div class="feature">
                    <div class="feature-icon">
                        <i class="fa-solid fa-shield-halved"></i>
                    </div>
                    <div>
                        <div class="feature-title">Secure Access</div>
                        <div class="feature-description">
                            Protect information with role-based access.
                        </div>
                    </div>
                </div>

            </div>

            <div class="security-note">
                <i class="fa-solid fa-shield-halved"></i>
                Secure account creation for Smart Tool Room users
            </div>
        </div>
    </section>

    <!-- RIGHT: REGISTRATION FORM -->
    <section class="form-panel">

        <div class="form-inner">

            <div class="form-heading">
                <div class="heading-icon">
                    <i class="fa-solid fa-user-plus"></i>
                </div>

                <div class="heading-text">
                    <h1>Register <span>Account</span></h1>
                    <p>Enter your details to get started.</p>
                </div>
            </div>

            <div class="progress-line">
                <span></span>
            </div>

            <div id="message" role="alert"></div>

            <form id="registerForm" autocomplete="on">

                <div class="form-grid">

                    <!-- FULL NAME -->
                    <div class="field">
                        <label for="fullName">
                            <i class="fa-solid fa-user"></i>
                            Full Name <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-user"></i>
                            <input
                                type="text"
                                id="fullName"
                                name="name"
                                placeholder="Enter your full name"
                                autocomplete="name"
                                maxlength="100"
                                required>
                        </div>
                    </div>

                    <!-- USERNAME -->
                    <div class="field">
                        <label for="username">
                            <i class="fa-solid fa-user"></i>
                            Username <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-user"></i>
                            <input
                                type="text"
                                id="username"
                                name="username"
                                placeholder="Choose a username"
                                autocomplete="username"
                                minlength="3"
                                maxlength="50"
                                required>
                        </div>
                    </div>

                    <!-- PASSWORD -->
                    <div class="field">
                        <label for="password">
                            <i class="fa-solid fa-lock"></i>
                            Password <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-lock"></i>

                            <input
                                type="password"
                                id="password"
                                name="password"
                                placeholder="Create a password"
                                autocomplete="new-password"
                                minlength="8"
                                required>

                            <button
                                type="button"
                                class="password-toggle"
                                id="togglePassword"
                                aria-label="Show password">
                                <i class="fa-regular fa-eye" id="eyeIcon"></i>
                            </button>
                        </div>
                    </div>

                    <!-- MOBILE -->
                    <div class="field">
                        <label for="mobile">
                            <i class="fa-solid fa-phone"></i>
                            Mobile Number <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-phone"></i>
                            <input
                                type="tel"
                                id="mobile"
                                name="mobile"
                                placeholder="Enter mobile number"
                                autocomplete="tel"
                                inputmode="numeric"
                                pattern="[0-9]{10}"
                                maxlength="10"
                                title="Enter a 10-digit mobile number"
                                required>
                        </div>
                    </div>

                    <!-- EMAIL -->
                    <div class="field">
                        <label for="email">
                            <i class="fa-solid fa-envelope"></i>
                            Email Address <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-envelope"></i>
                            <input
                                type="email"
                                id="email"
                                name="email"
                                placeholder="Enter your email address"
                                autocomplete="email"
                                maxlength="150"
                                required>
                        </div>
                    </div>

                    <!-- ROLE -->
                    <div class="field">
                        <label for="role">
                            <i class="fa-solid fa-users"></i>
                            Role <span class="required">*</span>
                        </label>

                        <div class="input-wrap role-select">
                            <i class="fa-solid fa-users"></i>

                            <select id="role" name="role" required>
                                <option value="" selected disabled>
                                    Select Role
                                </option>
                                <option value="CUSTOMER">Customer</option>
                                <option value="WORKER">Worker</option>
                            </select>
                        </div>
                    </div>

                </div>

                <button
                    type="submit"
                    class="register-button"
                    id="registerButton">

                    <i class="fa-solid fa-user-check"></i>
                    <span id="buttonText">CREATE ACCOUNT</span>
                    <i class="fa-solid fa-arrow-right"></i>
                </button>

            </form>

            <div class="form-divider">OR</div>

            <div class="signin-text">
                Already have an account?
                <a href="Index.jsp" id="signInLink">Sign in</a>
            </div>

            <a href="Index.jsp" class="home-button">
                <i class="fa-solid fa-house"></i>
                Back to Home
                <i class="fa-solid fa-arrow-right"></i>
            </a>

            <div class="form-footer">
                © 2026 Smart Tool Room &amp; Production Management System
            </div>

        </div>
    </section>

</div>

<script>
"use strict";

/* Existing backend registration endpoint */
const REGISTER_API = "http://localhost:8082/user/register";

const form = document.getElementById("registerForm");
const messageBox = document.getElementById("message");
const passwordInput = document.getElementById("password");
const roleSelect = document.getElementById("role");
const registerButton = document.getElementById("registerButton");
const buttonText = document.getElementById("buttonText");
const signInLink = document.getElementById("signInLink");

function showMessage(text, type) {
    messageBox.textContent = text;
    messageBox.className = type;
    messageBox.style.display = "block";
}

function clearMessage() {
    messageBox.textContent = "";
    messageBox.className = "";
    messageBox.style.display = "none";
}

/* Send users to the appropriate login page */
function updateSignInLink() {
    const destinations = {
        CUSTOMER: "CustomerLogin.jsp",
        WORKER: "WorkerLogin.jsp"
    };

    signInLink.href =
        destinations[roleSelect.value] || "Index.jsp";
}

roleSelect.addEventListener("change", updateSignInLink);

/* Show / hide password */
document.getElementById("togglePassword")
    .addEventListener("click", function () {

        const show = passwordInput.type === "password";

        passwordInput.type = show ? "text" : "password";

        document.getElementById("eyeIcon").className = show
            ? "fa-regular fa-eye-slash"
            : "fa-regular fa-eye";

        this.setAttribute(
            "aria-label",
            show ? "Hide password" : "Show password"
        );
    });

/* Register account */
form.addEventListener("submit", async function (event) {

    event.preventDefault();
    clearMessage();

    const name = document.getElementById("fullName").value.trim();
    const username = document.getElementById("username").value.trim();
    const password = passwordInput.value;
    const mobile = document.getElementById("mobile").value.trim();
    const email = document.getElementById("email").value.trim();
    const role = roleSelect.value;

    if (!name || !username || !password ||
        !mobile || !email || !role) {

        showMessage("Please complete all required fields.", "error");
        return;
    }

    if (password.length < 8) {
        showMessage(
            "Password must contain at least 8 characters.",
            "error"
        );
        return;
    }

    if (!/^[0-9]{10}$/.test(mobile)) {
        showMessage(
            "Enter a valid 10-digit mobile number.",
            "error"
        );
        return;
    }

    if (!["CUSTOMER", "WORKER"].includes(role)) {
        showMessage(
            "Please select Customer or Worker.",
            "error"
        );
        return;
    }

    registerButton.disabled = true;
    buttonText.textContent = "CREATING ACCOUNT...";

    try {
        const response = await fetch(REGISTER_API, {
            method: "POST",
            credentials: "include",
            headers: {
                "Content-Type": "application/json",
                "Accept": "application/json"
            },
            body: JSON.stringify({
                name: name,
                username: username,
                password: password,
                mobile: mobile,
                email: email,
                role: role
            })
        });

        const responseText = await response.text();
        let data = {};

        if (responseText.trim() !== "") {
            try {
                data = JSON.parse(responseText);
            } catch (error) {
                throw new Error(
                    "Unexpected server response. Check the registration API."
                );
            }
        }

        if (!response.ok || data.success === false) {
            throw new Error(
                data.message ||
                "Registration failed. Check the entered details."
            );
        }

        showMessage(
            data.message ||
            "Account created successfully. Redirecting to login...",
            "success"
        );

        const destinations = {
            CUSTOMER: "CustomerLogin.jsp",
            WORKER: "WorkerLogin.jsp"
        };

        const destination = destinations[role] || "Index.jsp";

        window.setTimeout(function () {
            window.location.href = destination;
        }, 1200);

    } catch (error) {
        console.error("Registration error:", error);

        showMessage(
            error.message ||
            "Unable to register. Check whether the backend API is running.",
            "error"
        );

    } finally {
        registerButton.disabled = false;
        buttonText.textContent = "CREATE ACCOUNT";
    }
});
</script>

</body>
</html>
