
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Worker Profile | Tool Room Management System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
      rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #f3f6f5;
    font-family: Arial, sans-serif;
    color: #263238;
}

/* Top Header */
.top-header {
    min-height: 74px;
    background: #07552f;
    color: white;
    padding: 15px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
}

.brand {
    font-size: 23px;
    font-weight: bold;
    display: flex;
    align-items: center;
    gap: 14px;
}

.user-menu {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 15px;
}

.user-avatar {
    width: 43px;
    height: 43px;
    border-radius: 50%;
    background: white;
    color: #07552f;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
}

/* Main Layout */
.layout {
    display: flex;
    min-height: calc(100vh - 74px);
}

/* Sidebar */
.sidebar {
    width: 245px;
    flex-shrink: 0;
    background: white;
    padding: 22px 14px;
    border-right: 1px solid #e4e9e6;
}

.sidebar a {
    display: flex;
    align-items: center;
    gap: 15px;
    text-decoration: none;
    color: #40504b;
    padding: 16px;
    margin-bottom: 8px;
    border-radius: 9px;
    transition: 0.2s;
}

.sidebar a:hover,
.sidebar a.active {
    background: #e7f4ec;
    color: #07552f;
    font-weight: bold;
}

.sidebar a i {
    width: 20px;
    text-align: center;
}

/* Main Content */
.main-content {
    flex: 1;
    min-width: 0;
    padding: 25px;
}

.breadcrumbs {
    margin-bottom: 20px;
    color: #64746e;
    display: flex;
    align-items: center;
    gap: 13px;
}

.breadcrumbs i {
    color: #07552f;
}

/* Profile Card */
.profile-card {
    display: grid;
    grid-template-columns: 36% 64%;
    background: white;
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 7px 24px rgba(0, 0, 0, 0.07);
}

/* Worker Photo Side */
.profile-left {
    background: linear-gradient(145deg, #eff9f2, #e0f1e7);
    padding: 30px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    min-width: 0;
}

.worker-image-container {
    width: 100%;
    max-width: 420px;
    height: 390px;
    border-radius: 14px;
    overflow: hidden;
    background: #dcebe1;
    display: flex;
    align-items: center;
    justify-content: center;
}

.worker-image {
    width: 100%;
    height: 100%;
    display: block;
    object-fit: cover;
    object-position: center 25%;
}

.photo-fallback {
    display: none;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    color: #07552f;
    height: 100%;
    width: 100%;
}

.photo-fallback i {
    font-size: 120px;
    margin-bottom: 15px;
}

.profile-left h2 {
    margin: 22px 0 8px;
    color: #07552f;
    font-size: 25px;
    font-weight: 800;
}

.profile-left p {
    color: #63776c;
    margin: 0;
}

.green-line {
    width: 75px;
    height: 4px;
    border-radius: 5px;
    background: #087443;
    margin-top: 22px;
}

/* Profile Details Side */
.profile-right {
    padding: 30px;
    min-width: 0;
}

.profile-title {
    color: #07552f;
    font-size: 30px;
    font-weight: bold;
    margin-bottom: 18px;
}

.info-row {
    display: grid;
    grid-template-columns: 44px 150px minmax(0, 1fr);
    align-items: center;
    gap: 14px;
    min-height: 57px;
    padding: 8px 0;
    border-bottom: 1px solid #e8eeea;
}

.info-icon {
    width: 42px;
    height: 42px;
    border-radius: 11px;
    background: #eaf6ee;
    color: #087443;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 18px;
}

.info-label {
    font-weight: bold;
    color: #344b41;
}

.info-value {
    overflow-wrap: anywhere;
    color: #17251e;
}

.status-badge {
    display: inline-block;
    background: #e4f6e9;
    color: #087443;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: bold;
}

.profile-actions {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 12px;
    margin-top: 25px;
}

.btn-green {
    background: #087443;
    color: white;
    border: 1px solid #087443;
    padding: 12px 18px;
    border-radius: 7px;
    text-decoration: none;
}

.btn-green:hover {
    background: #07552f;
    color: white;
}

.btn-outline-green {
    background: white;
    color: #087443;
    border: 1px solid #087443;
    padding: 12px 18px;
    border-radius: 7px;
}

.btn-outline-green:hover {
    background: #eaf6ee;
    color: #07552f;
}

#message {
    overflow-wrap: anywhere;
}

/* Responsive */
@media (max-width: 1050px) {
    .profile-card {
        grid-template-columns: 34% 66%;
    }

    .profile-left {
        padding: 20px;
    }

    .worker-image-container {
        height: 300px;
    }

    .profile-right {
        padding: 24px;
    }

    .info-row {
        grid-template-columns: 42px 110px minmax(0, 1fr);
        gap: 10px;
    }
}

@media (max-width: 760px) {
    .layout {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
        padding: 10px;
        display: flex;
        overflow-x: auto;
        border-right: 0;
        border-bottom: 1px solid #e4e9e6;
    }

    .sidebar a {
        flex-shrink: 0;
        padding: 12px;
        margin: 0 5px 0 0;
        gap: 8px;
    }

    .main-content {
        padding: 15px;
    }

    .profile-card {
        grid-template-columns: 1fr;
    }

    .profile-left {
        padding: 25px 20px;
    }

    .worker-image-container {
        max-width: 320px;
        height: 300px;
    }

    .profile-right {
        padding: 22px 18px;
    }

    .profile-title {
        font-size: 25px;
    }

    .info-row {
        grid-template-columns: 40px 95px minmax(0, 1fr);
        gap: 8px;
    }

    .brand {
        font-size: 17px;
    }

    .top-header {
        padding: 12px 16px;
    }
}
</style>
</head>

<body>

<header class="top-header">
    <div class="brand">
        <i class="fa-solid fa-gears"></i>
        <span>TOOL ROOM MANAGEMENT SYSTEM</span>
    </div>

    <div class="user-menu">
        <div class="user-avatar">
            <i class="fa-solid fa-user"></i>
        </div>
        <span id="headerUsername">Worker</span>
        <i class="fa-solid fa-chevron-down"></i>
    </div>
</header>

<div class="layout">

    <!-- Sidebar -->
    <aside class="sidebar">
        <a href="WorkerDashboard.jsp">
            <i class="fa-solid fa-house"></i>
            Dashboard
        </a>

        <a href="WorkerProfile.jsp" class="active">
            <i class="fa-solid fa-user"></i>
            My Profile
        </a>

        <a href="MyJobs.jsp">
            <i class="fa-solid fa-clipboard-list"></i>
            My Jobs
        </a>

        <a href="UpdateJobStatus.jsp">
            <i class="fa-solid fa-arrows-rotate"></i>
            Update Status
        </a>

        <a href="JobHistory.jsp">
            <i class="fa-solid fa-clock-rotate-left"></i>
            Job History
        </a>
    </aside>

    <!-- Main Content -->
    <main class="main-content">

        <div class="breadcrumbs">
            <i class="fa-solid fa-house"></i>
            <span>/</span>
            <span>Worker</span>
            <span>/</span>
            <strong>Profile</strong>
        </div>

        <div id="message" class="alert d-none" role="alert"></div>

        <section class="profile-card">

            <!-- Left side: Worker photo -->
            <div class="profile-left">

                <div class="worker-image-container">

                    <img
                        id="workerImage"
                        class="worker-image"
                        src="images/industrial-worker.jpg"
                        alt="Industrial Worker"
                        onerror="showPhotoFallback()">

                    <div id="photoFallback" class="photo-fallback">
                        <i class="fa-solid fa-helmet-safety"></i>
                        <strong>WORKER</strong>
                    </div>

                </div>

                <h2>WORKER PROFILE</h2>
                <p>Manage your worker information</p>
                <div class="green-line"></div>

            </div>

            <!-- Right side: Worker information -->
            <div class="profile-right">

                <h1 class="profile-title">Worker Profile</h1>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-users"></i>
                    </div>
                    <div class="info-label">Worker ID:</div>
                    <div class="info-value" id="workerId">—</div>
                </div>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-user-gear"></i>
                    </div>
                    <div class="info-label">User ID:</div>
                    <div class="info-value" id="userId">—</div>
                </div>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-user"></i>
                    </div>
                    <div class="info-label">Name:</div>
                    <div class="info-value" id="name">Loading...</div>
                </div>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-at"></i>
                    </div>
                    <div class="info-label">Username:</div>
                    <div class="info-value" id="username">—</div>
                </div>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-phone"></i>
                    </div>
                    <div class="info-label">Mobile:</div>
                    <div class="info-value" id="mobile">Loading...</div>
                </div>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-envelope"></i>
                    </div>
                    <div class="info-label">Email:</div>
                    <div class="info-value" id="email">Loading...</div>
                </div>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-wrench"></i>
                    </div>
                    <div class="info-label">Skill:</div>
                    <div class="info-value" id="skill">Loading...</div>
                </div>

                <div class="info-row">
                    <div class="info-icon">
                        <i class="fa-solid fa-shield-halved"></i>
                    </div>
                    <div class="info-label">Role:</div>
                    <div class="info-value">
                        <span id="role" class="status-badge">WORKER</span>
                    </div>
                </div>

                <div class="profile-actions">
                    <a href="WorkerDashboard.jsp" class="btn-green">
                        <i class="fa-solid fa-arrow-left me-2"></i>
                        Back to Dashboard
                    </a>

                    <button type="button"
                            class="btn-outline-green"
                            onclick="loadProfile()">
                        <i class="fa-solid fa-rotate me-2"></i>
                        Refresh
                    </button>
                </div>

            </div>
        </section>
    </main>
</div>

<script>
const API = "http://localhost:8082";

function displayValue(...values) {
    for (const value of values) {
        if (value !== null &&
            value !== undefined &&
            String(value).trim() !== "") {
            return String(value);
        }
    }
    return "Not available";
}

function showMessage(text, type) {
    const message = document.getElementById("message");
    message.textContent = text;
    message.className = "alert alert-" + type;
}

function showPhotoFallback() {
    document.getElementById("workerImage").style.display = "none";
    document.getElementById("photoFallback").style.display = "flex";
}

async function loadProfile() {
    const message = document.getElementById("message");
    message.className = "alert d-none";

    try {
        const response = await fetch(API + "/worker/auth/me", {
            method: "POST",
            credentials: "include",
            headers: {
                "Accept": "application/json"
            }
        });

        if (response.status === 401 || response.status === 403) {
            window.location.replace("WorkerLogin.jsp");
            return;
        }

        if (!response.ok) {
            throw new Error("HTTP " + response.status);
        }

        const data = await response.json();

        if (!data || data.success === false) {
            throw new Error(data?.message || "Profile data not found.");
        }

        const worker = data.worker || data;

        document.getElementById("workerId").textContent =
            displayValue(worker.worker_id);

        document.getElementById("userId").textContent =
            displayValue(worker.user_id);

        document.getElementById("name").textContent =
            displayValue(worker.worker_name, worker.name);

        document.getElementById("username").textContent =
            displayValue(worker.username);

        document.getElementById("headerUsername").textContent =
            displayValue(worker.username, "Worker");

        document.getElementById("mobile").textContent =
            displayValue(worker.mobile, worker.worker_mobile);

        document.getElementById("email").textContent =
            displayValue(worker.email, worker.worker_email);

        document.getElementById("skill").textContent =
            displayValue(worker.skill, worker.worker_skill);

        document.getElementById("role").textContent =
            displayValue(worker.role, "WORKER");

    } catch (error) {
        console.error("Profile loading error:", error);

        showMessage(
            "Profile load failed: " + error.message +
            ". Backend ani session check kara.",
            "danger"
        );
    }
}

document.addEventListener("DOMContentLoaded", loadProfile);
</script>

</body>
</html>