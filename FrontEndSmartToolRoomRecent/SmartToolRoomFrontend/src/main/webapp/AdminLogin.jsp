<%@ page language="java" contentType="text/html; charset=UTF-8"

    pageEncoding="UTF-8" %>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Login | Smart Tool Room</title>



<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"

      rel="stylesheet">



<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"

      rel="stylesheet">



<style>

* {

    margin: 0;

    padding: 0;

    box-sizing: border-box;

    font-family: "Segoe UI", Arial, sans-serif;

}



:root {

    --purple-dark: #351078;

    --purple: #6416ca;

    --purple-bright: #8b35f1;

    --purple-light: #f1eaff;

    --text: #23213b;

    --muted: #7b7895;

}



body {

    min-height: 100vh;

    padding: 25px;

    display: flex;

    align-items: center;

    justify-content: center;

    background:

        radial-gradient(circle at 5% 5%, #e4d9ff 0, transparent 27%),

        radial-gradient(circle at 95% 95%, #e8dcff 0, transparent 28%),

        #f7f5ff;

    color: var(--text);

}



/* MAIN CONTAINER */



.login-container {

    position: relative;

    width: 100%;

    max-width: 1200px;

    min-height: 660px;

    display: grid;

    grid-template-columns: 1fr 1fr;

    overflow: hidden;

    border-radius: 23px;

    background: white;

    box-shadow: 0 25px 65px rgba(65, 25, 135, 0.20);

}



/* LEFT IMAGE PANEL */



.left-section {

    position: relative;

    isolation: isolate;

    min-width: 0;

    min-height: 660px;

    overflow: hidden;

    background: var(--purple-dark);

    color: white;

}



.hero-image {

    position: absolute;

    inset: 0;

    z-index: -2;

    width: 100%;

    height: 100%;

    object-fit: cover;

    object-position: center;

}



/* More transparent overlay so the worker remains visible */

.hero-overlay {

    position: absolute;

    inset: 0;

    z-index: -1;

    pointer-events: none;

    background: linear-gradient(

        112deg,

        rgba(48, 8, 112, 0.76) 0%,

        rgba(76, 18, 153, 0.60) 44%,

        rgba(92, 29, 178, 0.32) 100%

    );

}



.left-section::before {

    content: "";

    position: absolute;

    width: 270px;

    height: 270px;

    border-radius: 50%;

    background: rgba(206, 160, 255, 0.10);

    top: -100px;

    left: -100px;

    z-index: -1;

    pointer-events: none;

}



.left-section::after {

    content: "";

    position: absolute;

    width: 230px;

    height: 230px;

    border-radius: 50%;

    background: rgba(189, 135, 255, 0.14);

    bottom: -120px;

    right: -90px;

    z-index: -1;

    pointer-events: none;

}



.left-content {

    position: relative;

    z-index: 1;

    min-height: 660px;

    padding: 36px;

    display: flex;

    flex-direction: column;

}



/* BRAND */



.brand {

    display: flex;

    align-items: center;

    gap: 13px;

    margin-bottom: 42px;

}



.brand-icon {

    font-size: 37px;

    color: white;

}



.brand-title {

    font-size: 20px;

    font-weight: 800;

    letter-spacing: 0.3px;

}



.brand-subtitle {

    margin-top: 4px;

    font-size: 12px;

    color: #eee1ff;

}



/* LEFT HEADING */



.left-section h1 {

    font-size: clamp(36px, 4vw, 51px);

    font-weight: 800;

    line-height: 1.05;

    margin-bottom: 17px;

    text-shadow: 0 2px 12px rgba(30, 0, 60, 0.25);

}



.left-section h1 span {

    display: block;

    color: #d1a0ff;

}



.heading-line {

    width: 55px;

    height: 5px;

    border-radius: 5px;

    background: #ce91ff;

    margin-bottom: 22px;

}



.left-section .description {

    max-width: 390px;

    color: #fff;

    font-size: 14px;

    line-height: 1.8;

    margin-bottom: 25px;

    text-shadow: 0 1px 8px rgba(25, 0, 50, .25);

}



/* FEATURES */



.features {

    margin-top: auto;

    max-width: 430px;

}



.feature {

    display: flex;

    align-items: center;

    gap: 13px;

    margin-top: 15px;

}



.feature-icon {

    width: 44px;

    height: 44px;

    flex-shrink: 0;

    border: 1px solid rgba(235, 210, 255, 0.8);

    border-radius: 50%;

    background: rgba(121, 43, 209, .58);

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 18px;

    color: white;

}



.feature-title {

    font-weight: 700;

    font-size: 13px;

}



.feature-text {

    color: #f0e4ff;

    font-size: 12px;

    line-height: 1.5;

    margin-top: 4px;

}



/* RIGHT FORM PANEL */



.right-section {

    min-width: 0;

    padding: 42px 48px;

    display: flex;

    flex-direction: column;

    justify-content: center;

    background: #fff;

}



.login-card {

    width: 100%;

    max-width: 410px;

    margin: auto;

}



/* ADMIN ICON */



.admin-icon {

    width: 77px;

    height: 77px;

    border-radius: 50%;

    background: var(--purple-light);

    color: var(--purple);

    display: flex;

    align-items: center;

    justify-content: center;

    margin: 0 auto 20px;

    font-size: 31px;

}



/* LOGIN TITLE */



.login-title {

    color: #23213b;

    font-size: clamp(24px, 2.5vw, 30px);

    font-weight: 800;

    text-align: center;

    line-height: 1.3;

    margin-bottom: 9px;

}



.login-title span {

    color: var(--purple);

}



.login-subtitle {

    color: var(--muted);

    text-align: center;

    font-size: 14px;

    line-height: 1.7;

    margin-bottom: 28px;

}



/* MESSAGE */



#loginMessage {

    display: none;

    padding: 12px 14px;

    border-radius: 9px;

    margin-bottom: 18px;

    font-size: 13px;

    line-height: 1.5;

    overflow-wrap: anywhere;

}



#loginMessage.error {

    display: block;

    background: #fff0f1;

    border: 1px solid #ffd1d5;

    color: #a32135;

}



#loginMessage.success {

    display: block;

    background: #edfaf2;

    border: 1px solid #c9ecd6;

    color: #17603d;

}



#loginMessage.info {

    display: block;

    background: #f4efff;

    border: 1px solid #e3d5ff;

    color: #5424a4;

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

    color: var(--purple);

    font-size: 17px;

    pointer-events: none;

}



.input-group-custom input {

    width: 100%;

    height: 53px;

    border: 1px solid #dfd7f5;

    border-radius: 12px;

    padding: 0 48px;

    outline: none;

    color: #25213c;

    background: #f8f6ff;

    font-size: 14px;

    transition: 0.2s;

}



.input-group-custom input:focus {

    border-color: #9250ed;

    background: white;

    box-shadow: 0 0 0 4px rgba(112, 35, 211, .10);

}



.input-group-custom input::placeholder {

    color: #9993b1;

}



.password-eye {

    position: absolute;

    right: 16px;

    top: 50%;

    transform: translateY(-50%);

    border: 0;

    background: transparent;

    color: #77718d;

    cursor: pointer;

    font-size: 18px;

    padding: 4px;

}



.password-eye:hover {

    color: var(--purple);

}



/* OPTIONS */



.login-options {

    display: flex;

    justify-content: space-between;

    align-items: center;

    gap: 12px;

    margin: 4px 0 24px;

    font-size: 12px;

}



.remember-label {

    display: flex;

    align-items: center;

    gap: 7px;

    color: #77738e;

    cursor: pointer;

}



.remember-label input {

    width: 15px;

    height: 15px;

    accent-color: var(--purple);

}



.forgot-link {

    color: var(--purple);

    font-weight: 700;

    text-decoration: none;

}



.forgot-link:hover {

    color: var(--purple-dark);

    text-decoration: underline;

}



/* LOGIN BUTTON */



.login-btn {

    width: 100%;

    min-height: 53px;

    border: 0;

    border-radius: 12px;

    color: white;

    font-size: 15px;

    font-weight: 800;

    letter-spacing: .4px;

    background: linear-gradient(110deg, #5512bd, #8a2ff0);

    box-shadow: 0 8px 20px rgba(103, 28, 201, .23);

    transition: .2s;

    cursor: pointer;

}



.login-btn:hover {

    background: linear-gradient(110deg, #40108e, #7322da);

    transform: translateY(-1px);

}



.login-btn:active {

    transform: scale(.99);

}



.login-btn:disabled {

    opacity: .65;

    cursor: wait;

    transform: none;

}



/* FOOTER */



.secure-note {

    display: flex;

    justify-content: center;

    align-items: center;

    gap: 8px;

    margin-top: 21px;

    font-size: 12px;

    color: #858099;

}



.secure-note i {

    color: var(--purple);

}



.separator {

    display: flex;

    align-items: center;

    gap: 14px;

    color: #9a94ae;

    font-size: 12px;

    margin: 24px 0 18px;

}



.separator::before,

.separator::after {

    content: "";

    flex: 1;

    height: 1px;

    background: #e8e3f3;

}



.login-footer {

    text-align: center;

    color: #858099;

    font-size: 12px;

    line-height: 1.8;

}



.login-footer strong {

    display: block;

    color: var(--purple);

    font-size: 13px;

}



/* RESPONSIVE */



/* BACK TO HOME BUTTON */
.home-btn {
    width: 100%;
    min-height: 48px;
    margin-top: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    padding: 12px 16px;
    border: 1.5px solid #7a32dc;
    border-radius: 12px;
    color: var(--purple);
    background: #f7f2ff;
    font-size: 14px;
    font-weight: 750;
    text-decoration: none;
    transition: background .2s ease, color .2s ease, transform .2s ease;
}

.home-btn:hover {
    background: linear-gradient(110deg, #5512bd, #8a2ff0);
    color: #fff;
    transform: translateY(-1px);
    box-shadow: 0 6px 16px rgba(103, 28, 201, .18);
}

.register-prompt {
    text-align: center;
    color: var(--muted);
    font-size: 13px;
    margin: 0 0 16px;
    line-height: 1.7;
}

.register-prompt a {
    color: var(--purple);
    font-weight: 800;
    text-decoration: none;
    margin-left: 4px;
}

.register-prompt a:hover {
    color: var(--purple-dark);
    text-decoration: underline;
}

/* Home button stays at the bottom of the login card */
.home-btn {
    margin-top: 18px;
}

@media (max-width: 900px) {

    body {

        padding: 16px;

    }



    .login-container {

        max-width: 610px;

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

        margin-bottom: 25px;

    }



    .left-section h1 {

        font-size: 39px;

    }



    .features {

        margin-top: 8px;

    }



    .feature:nth-child(n+3) {

        display: none;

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

        border-radius: 15px;

    }



    .left-content {

        padding: 22px 20px;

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



    .left-section .description {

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



    <!-- LEFT: ADMIN PORTAL -->

    <section class="left-section">



        <img

            src="images/admin-worker.png"

            class="hero-image"

            alt="Industrial worker in factory"

            onerror="this.onerror=null; this.style.display='none';">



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



            <h1>

                Admin

                <span>Portal</span>

            </h1>



            <div class="heading-line"></div>



            <p class="description">

                Welcome to Smart Tool Room &amp; Production Management

                System. Manage customers, workers, machines, jobs,

                payments and reports.

            </p>



            <div class="features">



                <div class="feature">

                    <div class="feature-icon">

                        <i class="bi bi-people-fill"></i>

                    </div>



                    <div>

                        <div class="feature-title">

                            Manage Customers &amp; Workers

                        </div>

                        <div class="feature-text">

                            Maintain customer and worker records

                        </div>

                    </div>

                </div>



                <div class="feature">

                    <div class="feature-icon">

                        <i class="bi bi-gear-fill"></i>

                    </div>



                    <div>

                        <div class="feature-title">

                            Production &amp; Machine Control

                        </div>

                        <div class="feature-text">

                            Manage tools, machines and job orders

                        </div>

                    </div>

                </div>



                <div class="feature">

                    <div class="feature-icon">

                        <i class="bi bi-bar-chart-fill"></i>

                    </div>



                    <div>

                        <div class="feature-title">

                            Reports &amp; Payments

                        </div>

                        <div class="feature-text">

                            Track operations and business reports

                        </div>

                    </div>

                </div>



            </div>

        </div>

    </section>



    <!-- RIGHT: LOGIN FORM -->

    <section class="right-section">



        <div class="login-card">



            <div class="admin-icon">

                <i class="bi bi-person-fill-lock"></i>

            </div>



            <h2 class="login-title">

                Welcome Back, <span>Admin!</span>

            </h2>



            <p class="login-subtitle">

                Please login to access the administration panel.

            </p>



            <div id="loginMessage" role="alert"></div>



            <form id="adminLoginForm" autocomplete="on">



                <div class="input-group-custom">

                    <i class="bi bi-person-fill input-icon"></i>



                    <input

                        type="text"

                        id="username"

                        name="username"

                        placeholder="Enter Admin Username"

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



                <button type="submit" class="login-btn" id="loginButton">

                    <i class="bi bi-box-arrow-in-right me-2"></i>

                    <span id="buttonText">ADMIN LOGIN</span>

                </button>



            </form>

            <div class="secure-note">

                <i class="bi bi-shield-lock"></i>

                Secure Administrator Login

            </div>



            <div class="separator">OR</div>

            <p class="register-prompt">
                Don't have an admin account?
                <a href="Register.jsp">Register here</a>
            </p>

            <div class="login-footer">
                Smart Tool Room &amp; Production Management System
                <strong>Admin Portal</strong>
            </div>

            <!-- Always keep Home navigation as the last action at the bottom -->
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



/*

 * Preserved from your uploaded file:

 * Backend endpoint: /user/login

 * Successful response must include userId and role = ADMIN.

 */

const ADMIN_LOGIN_URL = "http://localhost:8082/user/login";



const loginForm = document.getElementById("adminLoginForm");

const usernameInput = document.getElementById("username");

const passwordInput = document.getElementById("password");

const rememberCheckbox = document.getElementById("rememberUsername");

const loginButton = document.getElementById("loginButton");

const buttonText = document.getElementById("buttonText");

const loginMessage = document.getElementById("loginMessage");



function showMessage(message, type) {

    loginMessage.textContent = message;

    loginMessage.className = type;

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



/* Restore remembered username */

try {

    const savedUsername =

        localStorage.getItem("smartToolRoomAdminUsername");



    if (savedUsername) {

        usernameInput.value = savedUsername;

        rememberCheckbox.checked = true;

    }

} catch (error) {

    console.warn("Local storage is unavailable.", error);

}



/* Forgot password information */

document.getElementById("forgotPassword")

    .addEventListener("click", function (event) {

        event.preventDefault();



        showMessage(

            "Please contact your system administrator to reset your password.",

            "error"

        );

    });



/* Login submission */

loginForm.addEventListener("submit", async function (event) {

    event.preventDefault();

    clearMessage();



    const username = usernameInput.value.trim();

    const password = passwordInput.value;



    if (!username || !password) {

        showMessage(

            "Please enter username and password.",

            "error"

        );

        return;

    }



    loginButton.disabled = true;

    buttonText.textContent = "SIGNING IN...";



    showMessage("Verifying admin credentials...", "info");



    try {

        const response = await fetch(ADMIN_LOGIN_URL, {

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



        if (!response.ok) {

            throw new Error(

                data.message || "Login failed. Please check your credentials."

            );

        }



        console.log("Admin Login Response:", data);



        /*

         * Supports the existing response format,

         * and a nested user response if returned by the backend.

         */

        const admin = data.user || data;



        if (admin.userId == null && admin.user_id == null) {

            throw new Error(

                data.message || "Invalid username or password."

            );

        }



        if (

            !admin.role ||

            String(admin.role).toUpperCase() !== "ADMIN"

        ) {

            throw new Error(

                "Access denied. Please use a valid Admin account."

            );

        }



        if (rememberCheckbox.checked) {

            localStorage.setItem(

                "smartToolRoomAdminUsername",

                username

            );

        } else {

            localStorage.removeItem(

                "smartToolRoomAdminUsername"

            );

        }



        showMessage(

            "Admin login successful! Opening dashboard...",

            "success"

        );



        /* Relative redirect to your existing dashboard */
        window.location.href = "AdminDashboard.jsp";



    } catch (error) {

        console.error("Admin Login Error:", error);



        showMessage(

            error.message || "Login failed. Please try again.",

            "error"

        );



        loginButton.disabled = false;

        buttonText.textContent = "ADMIN LOGIN";

    }

});

</script>



</body>

</html>
