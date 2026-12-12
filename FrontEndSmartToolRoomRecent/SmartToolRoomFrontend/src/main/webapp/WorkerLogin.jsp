<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Worker Login | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
      rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

:root {
    --green-dark: #03472b;
    --green: #087443;
    --green-bright: #20c66b;
    --green-light: #eaf6ee;
    --text: #202b25;
    --muted: #7b8881;
}

body {
    margin: 0;
    min-height: 100vh;
    padding: 28px;

    display: flex;
    align-items: center;
    justify-content: center;

    background:
        radial-gradient(circle at 5% 5%, #dceaf8 0, transparent 27%),
        radial-gradient(circle at 95% 95%, #cfefda 0, transparent 28%),
        #f4f7f9;

    color: var(--text);
    font-family: Arial, Helvetica, sans-serif;
}

/* MAIN CONTAINER */

.login-container {
    width: 100%;
    max-width: 1220px;
    min-height: 680px;

    display: grid;
    grid-template-columns: 1.08fr 0.92fr;

    background: #fff;
    border-radius: 22px;
    overflow: hidden;

    box-shadow: 0 24px 65px rgba(24, 54, 39, 0.17);
}

/* LEFT PANEL */

.hero-panel {
    position: relative;
    overflow: hidden;
    min-height: 680px;

    background: #03472b;
    color: #fff;
    isolation: isolate;
}

.hero-photo {
    position: absolute;
    inset: 0;
    z-index: -2;

    width: 100%;
    height: 100%;

    object-fit: cover;
    object-position: center;
}

.hero-overlay {
    position: absolute;
    inset: 0;
    z-index: -1;
    pointer-events: none;

    background: linear-gradient(
        90deg,
        rgba(1, 47, 29, .98) 0%,
        rgba(2, 61, 36, .92) 38%,
        rgba(2, 53, 32, .62) 68%,
        rgba(1, 36, 23, .28) 100%
    );
}

.hero-content {
    position: relative;
    z-index: 1;

    min-height: 680px;
    padding: 40px 36px;

    display: flex;
    flex-direction: column;
}

.brand {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-bottom: 48px;
}

.brand-icon {
    font-size: 35px;
    color: #fff;
}

.brand-title {
    font-size: 19px;
    line-height: 1.3;
    font-weight: 800;
    letter-spacing: .3px;
}

.brand-subtitle {
    color: #d4e7db;
    font-size: 12px;
    margin-top: 4px;
}

.hero-heading {
    max-width: 410px;
    font-weight: 800;
    font-size: clamp(35px, 4vw, 52px);
    line-height: 1.08;
    margin: 0 0 20px;
}

.hero-heading span {
    color: var(--green-bright);
    display: block;
}

.hero-description {
    max-width: 370px;
    color: #e3eee7;
    line-height: 1.75;
    font-size: 15px;
    margin-bottom: 27px;
}

.features {
    max-width: 420px;
    margin-top: auto;
}

.feature {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-top: 17px;
}

.feature-icon {
    width: 43px;
    height: 43px;
    flex-shrink: 0;

    border: 1px solid rgba(36, 217, 115, .7);
    border-radius: 13px;
    background: rgba(10, 139, 72, .35);

    display: flex;
    justify-content: center;
    align-items: center;

    color: #d9ffe7;
    font-size: 18px;
}

.feature-title {
    font-weight: 700;
    font-size: 14px;
}

.feature-description {
    color: #d2e2d8;
    font-size: 12px;
    margin-top: 4px;
}

/* RIGHT PANEL */

.form-panel {
    background: #fff;
    padding: 38px 48px;

    display: flex;
    justify-content: center;
    align-items: center;
}

.login-card {
    width: 100%;
    max-width: 410px;
}

.login-symbol {
    width: 68px;
    height: 68px;

    background: #e4f5eb;
    color: var(--green);
    border-radius: 50%;

    margin: 0 auto 17px;

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 28px;
}

.login-heading {
    text-align: center;
    font-weight: 800;
    font-size: 31px;
    margin: 0 0 9px;
    color: #172b21;
}

.login-heading span {
    color: var(--green);
}

.login-subtitle {
    text-align: center;
    color: var(--muted);
    font-size: 14px;
    margin-bottom: 28px;
    line-height: 1.6;
}

/* LOGIN MESSAGES */

.login-message {
    display: none;
    padding: 12px 14px;
    border-radius: 9px;
    margin-bottom: 18px;

    font-size: 13px;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

.login-message.error {
    display: block;
    color: #a62121;
    background: #fff0f0;
    border: 1px solid #ffd1d1;
}

.login-message.success {
    display: block;
    color: #14643b;
    background: #eaf8ef;
    border: 1px solid #c8ecd5;
}

.login-message.info {
    display: block;
    color: #265c43;
    background: #eef8f1;
    border: 1px solid #d7ecde;
}

/* INPUTS */

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;

    font-size: 13px;
    font-weight: 700;
    color: #33473b;
}

.input-box {
    height: 53px;

    display: flex;
    align-items: center;
    gap: 12px;

    border: 1px solid #dce6df;
    border-radius: 11px;
    background: #f8faf9;
    padding: 0 14px;

    transition: .2s;
}

.input-box:focus-within {
    border-color: #159452;
    background: #fff;
    box-shadow: 0 0 0 3px rgba(8, 116, 67, .10);
}

.input-icon {
    color: var(--green);
    font-size: 17px;
    flex-shrink: 0;
}

.input-box input {
    min-width: 0;
    flex: 1;
    width: 100%;
    height: 100%;

    outline: none;
    border: 0;
    background: transparent;

    font: inherit;
    font-size: 14px;
    color: var(--text);
}

.input-box input::placeholder {
    color: #a0aaa4;
}

.password-toggle {
    border: 0;
    padding: 5px;
    color: #6e8075;
    background: transparent;
    cursor: pointer;
    font-size: 17px;
}

.password-toggle:hover {
    color: var(--green);
}

/* LOGIN OPTIONS */

.login-options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;

    margin: 5px 0 22px;
    font-size: 12px;
}

.remember {
    display: flex;
    align-items: center;
    gap: 7px;
    color: #6e7b73;
    cursor: pointer;
}

.remember input {
    width: 15px;
    height: 15px;
    accent-color: var(--green);
}

.forgot-link {
    color: var(--green);
    font-weight: 700;
    text-decoration: none;
}

.forgot-link:hover {
    color: var(--green-dark);
    text-decoration: underline;
}

/* LOGIN BUTTON */

.login-button {
    width: 100%;
    min-height: 54px;

    border: 0;
    border-radius: 11px;
    background: linear-gradient(100deg, #087443, #0b9251);
    color: #fff;

    font-size: 14px;
    font-weight: 800;
    letter-spacing: .5px;

    display: flex;
    align-items: center;
    justify-content: center;
    gap: 12px;

    cursor: pointer;
    box-shadow: 0 7px 16px rgba(8, 116, 67, .17);
    transition: .2s;
}

.login-button:hover {
    background: linear-gradient(100deg, #07552f, #087443);
    transform: translateY(-1px);
}

.login-button:disabled {
    opacity: .65;
    cursor: wait;
    transform: none;
}

/* OR DIVIDER */

.separator {
    display: flex;
    align-items: center;
    gap: 14px;

    margin: 22px 0 16px;

    color: #a0aaa4;
    font-size: 12px;
}

.separator::before,
.separator::after {
    content: "";
    height: 1px;
    flex: 1;
    background: #e0e7e2;
}

/* REGISTER LINK */

.register-prompt {
    margin: 0 0 14px;
    text-align: center;
    color: #7b8881;
    font-size: 13px;
}

.register-prompt a {
    color: var(--green);
    font-weight: 800;
    text-decoration: none;
    margin-left: 5px;
}

.register-prompt a:hover {
    color: var(--green-dark);
    text-decoration: underline;
}

/* BACK TO HOME BUTTON */

.back-home-btn {
    width: 100%;
    min-height: 47px;
    margin-top: 10px;
    padding: 10px 15px;

    display: flex;
    justify-content: center;
    align-items: center;
    gap: 9px;

    color: var(--green);
    background: #f0faf4;
    border: 1.5px solid #19a765;
    border-radius: 11px;

    font-size: 13px;
    font-weight: 800;
    text-decoration: none;

    transition: .2s;
}

.back-home-btn:hover {
    color: #fff;
    background: linear-gradient(110deg, #087443, #0ca66a);
    transform: translateY(-1px);
}

/* FOOTER */

.login-footer {
    text-align: center;
    color: #87938b;
    font-size: 12px;
    line-height: 1.8;
    margin-top: 16px;
}

.login-footer strong {
    display: block;
    color: var(--green);
    font-size: 13px;
    margin-top: 2px;
}

/* RESPONSIVE */

@media (max-width: 950px) {
    body {
        padding: 18px;
    }

    .login-container {
        max-width: 650px;
        grid-template-columns: 1fr;
    }

    .hero-panel,
    .hero-content {
        min-height: auto;
    }

    .hero-content {
        padding: 30px;
    }

    .brand {
        margin-bottom: 28px;
    }

    .hero-heading {
        font-size: 40px;
    }

    .hero-description {
        max-width: 440px;
    }

    .features {
        margin-top: 12px;
    }

    .feature:nth-child(n+4) {
        display: none;
    }

    .form-panel {
        padding: 36px 30px;
    }
}

@media (max-width: 480px) {
    body {
        padding: 10px;
    }

    .login-container {
        border-radius: 15px;
    }

    .hero-content {
        padding: 23px 20px;
    }

    .brand-icon {
        font-size: 28px;
    }

    .brand-title {
        font-size: 16px;
    }

    .brand-subtitle {
        font-size: 11px;
    }

    .hero-heading {
        font-size: 34px;
    }

    .hero-description {
        font-size: 13px;
    }

    .form-panel {
        padding: 30px 20px;
    }

    .login-heading {
        font-size: 27px;
    }

    .login-options {
        font-size: 11px;
    }
}
</style>
</head>

<body>

<div class="login-container">

    <!-- LEFT: WORKER PORTAL -->

    <section class="hero-panel">

        <img
            class="hero-photo"
            src="images/industrial-worker.png"
            alt="Industrial worker"
            onerror="this.style.display='none';">

        <div class="hero-overlay"></div>

        <div class="hero-content">

            <div class="brand">
                <div class="brand-icon">
                    <i class="fa-solid fa-gears"></i>
                </div>

                <div>
                    <div class="brand-title">Smart Tool Room</div>
                    <div class="brand-subtitle">
                        Production Management System
                    </div>
                </div>
            </div>

            <h1 class="hero-heading">
                Worker
                <span>Portal</span>
            </h1>

            <p class="hero-description">
                Login to access your assigned production jobs
                and update their status.
            </p>

            <div class="features">

                <div class="feature">
                    <div class="feature-icon">
                        <i class="fa-solid fa-clipboard-check"></i>
                    </div>
                    <div>
                        <div class="feature-title">
                            View your assigned jobs
                        </div>
                        <div class="feature-description">
                            Check daily and upcoming work
                        </div>
                    </div>
                </div>

                <div class="feature">
                    <div class="feature-icon">
                        <i class="fa-solid fa-gear"></i>
                    </div>
                    <div>
                        <div class="feature-title">
                            Manage production work
                        </div>
                        <div class="feature-description">
                            Update and track your progress
                        </div>
                    </div>
                </div>

                <div class="feature">
                    <div class="feature-icon">
                        <i class="fa-solid fa-arrows-rotate"></i>
                    </div>
                    <div>
                        <div class="feature-title">
                            Update job status
                        </div>
                        <div class="feature-description">
                            Mark work in progress or completed
                        </div>
                    </div>
                </div>

                <div class="feature">
                    <div class="feature-icon">
                        <i class="fa-solid fa-circle-check"></i>
                    </div>
                    <div>
                        <div class="feature-title">
                            Track your contribution
                        </div>
                        <div class="feature-description">
                            Keep your work history updated
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- RIGHT: LOGIN FORM -->

    <section class="form-panel">

        <div class="login-card">

            <div class="login-symbol">
                <i class="fa-solid fa-helmet-safety"></i>
            </div>

            <h2 class="login-heading">
                Worker <span>Login</span>
            </h2>

            <p class="login-subtitle">
                Sign in to access your Worker Dashboard.
            </p>

            <div id="loginMessage"
                 class="login-message"
                 role="alert"></div>

            <form id="loginForm" autocomplete="on">

                <div class="form-group">
                    <label for="username">Username</label>

                    <div class="input-box">
                        <i class="fa-regular fa-user input-icon"></i>

                        <input
                            type="text"
                            id="username"
                            name="username"
                            placeholder="Enter worker username"
                            autocomplete="username"
                            required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>

                    <div class="input-box">
                        <i class="fa-solid fa-lock input-icon"></i>

                        <input
                            type="password"
                            id="password"
                            name="password"
                            placeholder="Enter password"
                            autocomplete="current-password"
                            required>

                        <button
                            type="button"
                            class="password-toggle"
                            id="togglePassword"
                            aria-label="Show password">

                            <i class="fa-regular fa-eye"
                               id="eyeIcon"></i>
                        </button>
                    </div>
                </div>

                <div class="login-options">

                    <label class="remember">
                        <input type="checkbox" id="rememberMe">
                        <span>Remember username</span>
                    </label>

                    <a href="#"
                       class="forgot-link"
                       id="forgotPassword">
                        Forgot Password?
                    </a>
                </div>

                <button
                    type="submit"
                    class="login-button"
                    id="loginButton">

                    <i class="fa-solid fa-arrow-right"></i>
                    <span id="loginButtonText">SIGN IN</span>
                </button>

            </form>

            <!-- REGISTER LINK -->

            <div class="separator">OR</div>

            <p class="register-prompt">
                Don't have an account?
                <a href="Register.jsp">Register here</a>
            </p>

            <!-- BACK TO HOME BUTTON -->

            <a href="Index.jsp" class="back-home-btn">
                <i class="fa-solid fa-house"></i>
                <span>Back to Home</span>
                <i class="fa-solid fa-arrow-right"></i>
            </a>

            <!-- FOOTER -->

            <div class="login-footer">
                Smart Tool Room &amp; Production Management System
                <strong>Worker Portal</strong>
            </div>

        </div>
    </section>

</div>

<script>
"use strict";

const API_BASE_URL = "http://localhost:8082";
const LOGIN_URL = API_BASE_URL + "/worker/auth/login";

const loginForm = document.getElementById("loginForm");
const usernameInput = document.getElementById("username");
const passwordInput = document.getElementById("password");

const loginButton = document.getElementById("loginButton");
const loginButtonText = document.getElementById("loginButtonText");
const loginMessage = document.getElementById("loginMessage");

const togglePassword = document.getElementById("togglePassword");
const eyeIcon = document.getElementById("eyeIcon");
const rememberMe = document.getElementById("rememberMe");

/* Show message */

function showMessage(text, type) {
    loginMessage.textContent = text;
    loginMessage.className = "login-message " + type;
}

function clearMessage() {
    loginMessage.textContent = "";
    loginMessage.className = "login-message";
}

/* Support both direct and nested worker API responses */

function getWorkerObject(result) {
    if (result && result.worker &&
        typeof result.worker === "object") {
        return result.worker;
    }

    return result || {};
}

/* Show / hide password */

togglePassword.addEventListener("click", function () {
    const show = passwordInput.type === "password";

    passwordInput.type = show ? "text" : "password";

    eyeIcon.className = show
        ? "fa-regular fa-eye-slash"
        : "fa-regular fa-eye";

    togglePassword.setAttribute(
        "aria-label",
        show ? "Hide password" : "Show password"
    );
});

/* Remember username only */

try {
    const savedUsername =
        localStorage.getItem("smartToolRoomWorkerUsername");

    if (savedUsername) {
        usernameInput.value = savedUsername;
        rememberMe.checked = true;
    }
} catch (error) {
    console.warn("Local storage is unavailable.", error);
}

/* Password recovery information */

document.getElementById("forgotPassword")
    .addEventListener("click", function (event) {

        event.preventDefault();

        showMessage(
            "Please contact the system administrator to reset your password.",
            "info"
        );
    });

/* Worker login */

loginForm.addEventListener("submit", async function (event) {
    event.preventDefault();
    clearMessage();

    const username = usernameInput.value.trim();
    const password = passwordInput.value;

    if (!username || !password) {
        showMessage(
            "Please enter both username and password.",
            "error"
        );
        return;
    }

    loginButton.disabled = true;
    loginButtonText.textContent = "SIGNING IN...";

    showMessage("Checking your credentials...", "info");

    try {
        const response = await fetch(LOGIN_URL, {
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
        let result = {};

        if (responseText.trim() !== "") {
            try {
                result = JSON.parse(responseText);
            } catch (parseError) {
                throw new Error(
                    "Invalid server response. Check the backend console."
                );
            }
        }

        if (!response.ok || result.success === false) {
            throw new Error(
                result.message ||
                "Login failed. Check your username and password."
            );
        }

        const worker = getWorkerObject(result);
        const role = String(worker.role || "").trim().toUpperCase();

        const workerId = worker.worker_id ?? worker.workerId;
        const userId = worker.user_id ?? worker.userId;

        if (role !== "WORKER") {
            throw new Error(
                "Worker role was not received correctly from the backend."
            );
        }

        if (workerId === undefined ||
            workerId === null ||
            workerId === "") {

            throw new Error(
                "Worker ID is missing. Check the worker account mapping."
            );
        }

        /*
         * Session storage is for UI only.
         * Backend session cookie is responsible for authorization.
         */

        sessionStorage.setItem("workerId", String(workerId));

        sessionStorage.setItem(
            "workerUserId",
            userId == null ? "" : String(userId)
        );

        sessionStorage.setItem(
            "workerUsername",
            String(worker.username || username)
        );

        sessionStorage.setItem(
            "username",
            String(worker.username || username)
        );

        sessionStorage.setItem(
            "workerName",
            String(worker.worker_name || worker.name || "")
        );

        sessionStorage.setItem("role", "WORKER");

        if (rememberMe.checked) {
            localStorage.setItem(
                "smartToolRoomWorkerUsername",
                username
            );
        } else {
            localStorage.removeItem(
                "smartToolRoomWorkerUsername"
            );
        }

        showMessage(
            "Login successful. Opening Worker Dashboard...",
            "success"
        );

        window.location.href = "WorkerDashboard.jsp";

    } catch (error) {
        console.error("Worker login error:", error);

        showMessage(
            error.message || "Unable to login. Please try again.",
            "error"
        );

        loginButton.disabled = false;
        loginButtonText.textContent = "SIGN IN";
    }
});
</script>

</body>
</html>