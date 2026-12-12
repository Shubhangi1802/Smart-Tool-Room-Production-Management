<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Change Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0f4c81,#1e90ff,#6dd5fa);
    font-family:Segoe UI,sans-serif;
}

.password-card{
    width:430px;
    background:white;
    padding:35px;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,.25);
}

.icon-box{
    width:65px;
    height:65px;
    margin:auto;
    border-radius:50%;
    background:#e8f0fe;
    color:#174ea6;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:30px;
}

.password-card h2{
    text-align:center;
    margin-top:15px;
    font-weight:bold;
    color:#173b6c;
}

.subtitle{
    text-align:center;
    color:#777;
    margin-bottom:25px;
}

.form-control{
    height:45px;
    border-radius:10px;
}

.btn-change{
    width:100%;
    height:45px;
    border:none;
    border-radius:25px;
    background:#174ea6;
    color:white;
    font-weight:bold;
    font-size:16px;
}

.btn-change:hover{
    background:#0d2b5e;
}

.back-btn{
    width:100%;
    margin-top:10px;
    border-radius:25px;
}

</style>

</head>

<body>

<div class="password-card">

    <div class="icon-box">

        <i class="bi bi-shield-lock-fill"></i>

    </div>

    <h2>Change Password</h2>

    <div class="subtitle">
        Update your Admin account password
    </div>


    <!-- Username -->

    <div class="mb-3">

        <label class="form-label">
            <i class="bi bi-person-fill"></i>
            Username
        </label>

        <input type="text"
               id="username"
               class="form-control"
               placeholder="Enter username">

    </div>


    <!-- Old Password -->

    <div class="mb-3">

        <label class="form-label">
            <i class="bi bi-lock-fill"></i>
            Current Password
        </label>

        <input type="password"
               id="oldPassword"
               class="form-control"
               placeholder="Enter current password">

    </div>


    <!-- New Password -->

    <div class="mb-3">

        <label class="form-label">
            <i class="bi bi-key-fill"></i>
            New Password
        </label>

        <input type="password"
               id="newPassword"
               class="form-control"
               placeholder="Enter new password">

    </div>


    <!-- Confirm Password -->

    <div class="mb-3">

        <label class="form-label">
            <i class="bi bi-check-circle-fill"></i>
            Confirm New Password
        </label>

        <input type="password"
               id="confirmPassword"
               class="form-control"
               placeholder="Confirm new password">

    </div>


    <button type="button"
            class="btn-change"
            onclick="changePassword()">

        <i class="bi bi-shield-check me-2"></i>
        Change Password

    </button>


    <button type="button"
            class="btn btn-secondary back-btn"
            onclick="window.location.href='AdminDashboard.jsp'">

        <i class="bi bi-arrow-left me-2"></i>
        Back to Dashboard

    </button>

</div>


<script src="js/changePassword.js"></script>

</body>

</html>