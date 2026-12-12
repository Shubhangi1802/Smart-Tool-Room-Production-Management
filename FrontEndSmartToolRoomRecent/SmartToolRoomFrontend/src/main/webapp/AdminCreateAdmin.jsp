
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Create Admin | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
      rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

:root {
    --purple: #6d28d9;
    --purple-dark: #351078;
    --purple-bright: #923bfa;
    --ink: #1d2345;
    --muted: #7f87a4;
}

body {
    margin: 0;
    min-height: 100vh;
    padding: 24px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: "Segoe UI", Arial, sans-serif;
    color: var(--ink);
    background:
        radial-gradient(circle at 5% 5%, #e2d8ff 0, transparent 30%),
        radial-gradient(circle at 95% 95%, #dce6ff 0, transparent 30%),
        #f5f4ff;
}

/* MAIN CONTAINER */

.page-container {
    width: 100%;
    max-width: 1120px;
    min-height: 620px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    overflow: hidden;
    border-radius: 24px;
    background: #fff;
    box-shadow: 0 25px 70px rgba(61, 32, 133, .20);
}

/* LEFT INDUSTRIAL IMAGE PANEL */

.image-panel {
    position: relative;
    isolation: isolate;
    min-width: 0;
    display: flex;
    flex-direction: column;
    padding: 35px;
    overflow: hidden;
    color: white;

    background-color: #351078;
    background-image:
        linear-gradient(
            135deg,
            rgba(43, 9, 112, .94),
            rgba(81, 26, 174, .80) 56%,
            rgba(25, 54, 153, .70)
        ),
        url("images/admin-workshop.png");

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
}

.image-panel::before,
.image-panel::after {
    content: "";
    position: absolute;
    z-index: -1;
    pointer-events: none;
    border: 38px solid rgba(255, 255, 255, .10);
    border-radius: 50%;
}

.image-panel::before {
    width: 260px;
    height: 260px;
    top: -130px;
    left: -130px;
}

.image-panel::after {
    width: 290px;
    height: 290px;
    bottom: -160px;
    right: -150px;
}

.brand {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-bottom: 58px;
}

.brand-icon {
    font-size: 36px;
}

.brand-title {
    font-size: 19px;
    font-weight: 900;
    letter-spacing: .3px;
}

.brand-subtitle {
    margin-top: 4px;
    color: #e2d7ff;
    font-size: 12px;
}

.hero-icon {
    width: 75px;
    height: 75px;
    display: grid;
    place-items: center;
    margin-bottom: 22px;
    border: 1px solid rgba(255, 255, 255, .38);
    border-radius: 21px;
    background: rgba(255, 255, 255, .15);
    font-size: 33px;
}

.hero-title {
    margin: 0 0 16px;
    font-size: clamp(35px, 4vw, 48px);
    line-height: 1.08;
    font-weight: 900;
}

.hero-title span {
    display: block;
    color: #cfb1ff;
}

.heading-line {
    width: 55px;
    height: 5px;
    margin-bottom: 20px;
    border-radius: 8px;
    background: #cba8ff;
}

.hero-description {
    max-width: 390px;
    font-size: 14px;
    line-height: 1.8;
    color: #f0eaff;
}

.features {
    margin-top: auto;
}

.feature {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-top: 18px;
}

.feature-icon {
    width: 45px;
    height: 45px;
    display: grid;
    place-items: center;
    flex-shrink: 0;
    border: 1px solid rgba(255, 255, 255, .36);
    border-radius: 14px;
    background: rgba(255, 255, 255, .15);
    font-size: 17px;
}

.feature-title {
    font-size: 13px;
    font-weight: 800;
}

.feature-description {
    margin-top: 4px;
    font-size: 12px;
    line-height: 1.5;
    color: #e4dcff;
}

/* RIGHT FORM PANEL */

.form-panel {
    min-width: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 38px 42px;
    background:
        radial-gradient(circle at 100% 0, #f1e9ff 0, transparent 29%),
        #fff;
}

.form-inner {
    width: 100%;
    max-width: 390px;
}

.form-icon {
    width: 70px;
    height: 70px;
    margin: 0 auto 18px;
    display: grid;
    place-items: center;
    border-radius: 22px;
    background: #efe7ff;
    color: var(--purple);
    font-size: 30px;
}

h1 {
    text-align: center;
    margin: 0 0 9px;
    font-size: 28px;
    font-weight: 900;
    color: #1b2042;
}

h1 span {
    color: var(--purple);
}

.subtitle {
    margin: 0 0 25px;
    text-align: center;
    color: var(--muted);
    font-size: 13px;
    line-height: 1.7;
}

/* MESSAGE */

#message {
    display: none;
    margin-bottom: 18px;
    padding: 12px 13px;
    border-radius: 10px;
    font-size: 12px;
    line-height: 1.6;
    overflow-wrap: anywhere;
}

#message.error {
    display: block;
    color: #a32337;
    background: #fff0f2;
    border: 1px solid #ffd0d7;
}

#message.success {
    display: block;
    color: #17623f;
    background: #edfaf2;
    border: 1px solid #c9ecd8;
}

#message.info {
    display: block;
    color: #5b25ae;
    background: #f5efff;
    border: 1px solid #e3d3ff;
}

/* INPUTS */

.form-group {
    margin-bottom: 19px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    color: #343454;
    font-size: 13px;
    font-weight: 800;
}

.form-group label > i {
    margin-right: 7px;
    color: var(--purple);
}

.input-wrap {
    display: flex;
    align-items: center;
    gap: 11px;
    height: 52px;
    padding: 0 14px;
    border: 1px solid #ded8f6;
    border-radius: 12px;
    background: #f9f7ff;
    transition: .2s ease;
}

.input-wrap:focus-within {
    border-color: #8950e8;
    background: #fff;
    box-shadow: 0 0 0 4px rgba(109, 40, 217, .10);
}

.input-wrap > i {
    flex-shrink: 0;
    color: #8055c5;
    font-size: 15px;
}

.input-wrap input {
    width: 100%;
    min-width: 0;
    height: 100%;
    padding: 0;
    border: 0;
    outline: 0;
    background: transparent;
    color: #252543;
    font-family: inherit;
    font-size: 13px;
}

.input-wrap input::placeholder {
    color: #9292ad;
}

/* SHOW / HIDE PASSWORD */

.password-toggle {
    display: grid;
    place-items: center;
    flex-shrink: 0;
    width: 34px;
    height: 38px;
    border: 0;
    border-radius: 8px;
    background: transparent;
    color: #756c98;
    cursor: pointer;
}

.password-toggle:hover {
    background: #eee6ff;
    color: var(--purple);
}

.password-toggle:focus-visible {
    outline: 2px solid var(--purple);
}

/* BUTTONS */

.create-button {
    width: 100%;
    min-height: 52px;
    margin-top: 8px;
    border: 0;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 11px;
    background: linear-gradient(105deg, #5216c6, #9838f6);
    color: white;
    font-size: 13px;
    font-weight: 900;
    box-shadow: 0 9px 22px rgba(103, 39, 212, .23);
    cursor: pointer;
    transition: .2s;
}

.create-button:hover {
    filter: brightness(.95);
    transform: translateY(-1px);
}

.create-button:disabled {
    opacity: .65;
    cursor: wait;
    transform: none;
}

.back-button {
    width: 100%;
    min-height: 46px;
    margin-top: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    border: 1.5px solid #9c6af5;
    border-radius: 11px;
    background: #faf7ff;
    color: var(--purple);
    font-size: 12px;
    font-weight: 800;
    text-decoration: none;
    transition: .2s;
}

.back-button:hover {
    color: white;
    background: var(--purple);
}

.form-footer {
    margin-top: 19px;
    text-align: center;
    color: #9292a9;
    font-size: 10px;
    line-height: 1.7;
}

/* RESPONSIVE */

@media (max-width: 850px) {
    body {
        padding: 14px;
    }

    .page-container {
        max-width: 520px;
        grid-template-columns: 1fr;
    }

    .image-panel {
        min-height: 440px;
    }

    .brand {
        margin-bottom: 32px;
    }

    .image-panel .features {
        margin-top: 20px;
    }

    .form-panel {
        padding: 32px 28px;
    }
}

@media (max-width: 480px) {
    body {
        padding: 8px;
        align-items: flex-start;
    }

    .page-container {
        border-radius: 16px;
    }

    .image-panel {
        min-height: 420px;
        padding: 24px 20px;
    }

    .brand-title {
        font-size: 17px;
    }

    .brand-icon {
        font-size: 30px;
    }

    .hero-title {
        font-size: 36px;
    }

    .form-panel {
        padding: 29px 20px;
    }

    h1 {
        font-size: 25px;
    }
}
</style>
</head>

<body>

<main class="page-container">

    <!-- LEFT: INDUSTRIAL WORKSHOP BACKGROUND -->
    <section class="image-panel">

        <div class="brand">
            <div class="brand-icon">
                <i class="fa-solid fa-gears"></i>
            </div>

            <div>
                <div class="brand-title">SMART TOOL ROOM</div>
                <div class="brand-subtitle">
                    Production Management System
                </div>
            </div>
        </div>

        <div class="hero-icon">
            <i class="fa-solid fa-user-shield"></i>
        </div>

        <h2 class="hero-title">
            Create New
            <span>Administrator</span>
        </h2>

        <div class="heading-line"></div>

        <p class="hero-description">
            Manage production operations securely with
            administrator-level access to the Smart Tool Room
            Management System.
        </p>

        <div class="features">

            <div class="feature">
                <div class="feature-icon">
                    <i class="fa-solid fa-users-gear"></i>
                </div>
                <div>
                    <div class="feature-title">
                        User &amp; Access Management
                    </div>
                    <div class="feature-description">
                        Manage authorized system accounts.
                    </div>
                </div>
            </div>

            <div class="feature">
                <div class="feature-icon">
                    <i class="fa-solid fa-industry"></i>
                </div>
                <div>
                    <div class="feature-title">
                        Production Management
                    </div>
                    <div class="feature-description">
                        Oversee tools, machines and job orders.
                    </div>
                </div>
            </div>

            <div class="feature">
                <div class="feature-icon">
                    <i class="fa-solid fa-shield-halved"></i>
                </div>
                <div>
                    <div class="feature-title">
                        Secure Administrator Access
                    </div>
                    <div class="feature-description">
                        Only authenticated administrators can create accounts.
                    </div>
                </div>
            </div>

        </div>
    </section>

    <!-- RIGHT: CREATE ADMIN FORM -->
    <section class="form-panel">

        <div class="form-inner">

            <div class="form-icon">
                <i class="fa-solid fa-user-plus"></i>
            </div>

            <h1>Create New <span>Admin</span></h1>

            <p class="subtitle">
                Authorized administrator access only
            </p>

            <div id="message" role="alert"></div>

            <form id="adminForm" autocomplete="on">

                <div class="form-group">
                    <label for="username">
                        <i class="fa-solid fa-user"></i>
                        Admin Username
                    </label>

                    <div class="input-wrap">
                        <i class="fa-solid fa-user"></i>

                        <input type="text"
                               id="username"
                               name="username"
                               placeholder="Enter a new username"
                               minlength="3"
                               maxlength="100"
                               autocomplete="username"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="password">
                        <i class="fa-solid fa-lock"></i>
                        Password
                    </label>

                    <div class="input-wrap">
                        <i class="fa-solid fa-lock"></i>

                        <input type="password"
                               id="password"
                               name="password"
                               placeholder="Minimum 8 characters"
                               minlength="8"
                               autocomplete="new-password"
                               required>

                        <button type="button"
                                id="togglePassword"
                                class="password-toggle"
                                aria-label="Show password"
                                aria-pressed="false">
                            <i class="fa-regular fa-eye"
                               id="eyeIcon"></i>
                        </button>
                    </div>
                </div>

                <button type="submit"
                        class="create-button"
                        id="createBtn">
                    <i class="fa-solid fa-user-plus"></i>
                    <span id="btnText">CREATE ADMIN ACCOUNT</span>
                    <i class="fa-solid fa-arrow-right"></i>
                </button>

            </form>

            <a href="AdminDashboard.jsp" class="back-button">
                <i class="fa-solid fa-arrow-left"></i>
                Back to Admin Dashboard
            </a>

            <div class="form-footer">
                <i class="fa-solid fa-shield-halved"></i>
                Secure Admin Account Creation
                <br>
                Smart Tool Room &amp; Production Management System
            </div>

        </div>
    </section>

</main>

<script>
"use strict";

const API =
    "http://localhost:8082/admin/users/create-admin";

const form = document.getElementById("adminForm");
const usernameInput = document.getElementById("username");
const passwordInput = document.getElementById("password");
const messageBox = document.getElementById("message");
const createBtn = document.getElementById("createBtn");
const btnText = document.getElementById("btnText");
const togglePassword = document.getElementById("togglePassword");
const eyeIcon = document.getElementById("eyeIcon");

/* Show and hide password */
togglePassword.addEventListener("click", function () {
    const isHidden = passwordInput.type === "password";

    passwordInput.type = isHidden ? "text" : "password";

    eyeIcon.className = isHidden
        ? "fa-regular fa-eye-slash"
        : "fa-regular fa-eye";

    togglePassword.setAttribute(
        "aria-label",
        isHidden ? "Hide password" : "Show password"
    );

    togglePassword.setAttribute(
        "aria-pressed",
        String(isHidden)
    );
});

/* Display backend responses */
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

/* Create new admin */
form.addEventListener("submit", async function (event) {
    event.preventDefault();
    clearMessage();

    const username = usernameInput.value.trim();
    const password = passwordInput.value;

    if (username.length < 3 || username.length > 100) {
        showMessage(
            "Username must contain 3 to 100 characters.",
            "error"
        );
        return;
    }

    if (password.length < 8) {
        showMessage(
            "Password must contain at least 8 characters.",
            "error"
        );
        return;
    }

    createBtn.disabled = true;
    btnText.textContent = "CREATING ACCOUNT...";

    try {
        const response = await fetch(API, {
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
                    "Unexpected backend response. Check the Spring Boot logs."
                );
            }
        }

        if (!response.ok || data.success === false) {
            if (response.status === 401 || response.status === 403) {
                throw new Error(
                    data.message ||
                    "Admin session not detected. Login again as an administrator."
                );
            }

            throw new Error(
                data.message ||
                "Could not create the Admin account."
            );
        }

        showMessage(
            data.message ||
            "Admin account created successfully.",
            "success"
        );

        form.reset();
        passwordInput.type = "password";
        eyeIcon.className = "fa-regular fa-eye";
        togglePassword.setAttribute("aria-label", "Show password");
        togglePassword.setAttribute("aria-pressed", "false");

    } catch (error) {
        console.error("Admin creation error:", error);

        showMessage(
            error.message ||
            "Request failed. Check the backend and Admin session.",
            "error"
        );

    } finally {
        createBtn.disabled = false;
        btnText.textContent = "CREATE ADMIN ACCOUNT";
    }
});
</script>

</body>
</html>
