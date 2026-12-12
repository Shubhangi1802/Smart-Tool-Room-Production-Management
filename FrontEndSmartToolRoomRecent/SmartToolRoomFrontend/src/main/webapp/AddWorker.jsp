<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Add Worker</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<style>

/* ================= BODY ================= */

body {
    min-height: 100vh;
    margin: 0;

    font-family: "Segoe UI", Arial, sans-serif;

    background: linear-gradient(
        135deg,
        #f4edff,
        #eee4ff,
        #f9f7ff
    );

    display: flex;
    align-items: center;
    justify-content: center;

    padding: 35px 15px;
}


/* ================= CARD ================= */

.worker-card {
    width: 100%;
    max-width: 560px;

    background: #ffffff;

    border-radius: 18px;

    overflow: hidden;

    border: 1px solid #e3d6f2;

    box-shadow:
        0 15px 40px rgba(70, 35, 110, 0.16);
}


/* ================= HEADER ================= */

.worker-header {

    background: linear-gradient(
        135deg,
        #4b2174,
        #642aa1,
        #813bd0
    );

    color: white;

    text-align: center;

    padding: 28px 20px 25px;

    border-top: 5px solid #a96ddd;
}


/* ================= ICON ================= */

.worker-icon {

    width: 58px;
    height: 58px;

    margin: 0 auto 10px;

    border-radius: 50%;

    display: flex;

    align-items: center;
    justify-content: center;

    font-size: 24px;

    background: rgba(255,255,255,0.16);

    border: 1px solid rgba(255,255,255,0.45);
}


/* ================= TITLE ================= */

.worker-header h3 {

    margin: 0;

    font-size: 27px;

    font-weight: 700;
}


.worker-header p {

    margin: 5px 0 0;

    font-size: 13px;

    color: #eee4fa;
}


/* ================= BODY ================= */

.worker-body {

    padding: 30px 35px 25px;
}


/* ================= LABEL ================= */

.form-label {

    color: #452466;

    font-size: 14px;

    font-weight: 600;

    margin-bottom: 7px;
}


/* ================= INPUT GROUP ================= */

.input-group-custom {

    position: relative;

    margin-bottom: 20px;
}


/* ================= INPUT ICON ================= */

.input-group-custom i {

    position: absolute;

    left: 15px;

    top: 50%;

    transform: translateY(-50%);

    color: #7137b1;

    font-size: 15px;

    z-index: 2;
}


/* ================= INPUT ================= */

.form-control {

    height: 47px;

    padding-left: 43px;

    border-radius: 9px;

    border: 1px solid #d8c9e8;

    background: #fcfaff;

    font-size: 14px;

    transition: 0.25s ease;
}


.form-control::placeholder {

    color: #a69ab2;
}


.form-control:hover {

    border-color: #b995d5;

    background: #ffffff;
}


.form-control:focus {

    border-color: #7137b1;

    background: #ffffff;

    box-shadow:
        0 0 0 3px rgba(113,55,177,0.12);
}


/* ================= BUTTON AREA ================= */

.button-area {

    display: flex;

    justify-content: center;

    align-items: center;

    gap: 10px;

    margin-top: 8px;
}


/* ================= COMMON BUTTON ================= */

.action-btn {

    border: none;

    border-radius: 8px;

    height: 43px;

    padding: 0 18px;

    font-size: 14px;

    font-weight: 600;

    display: inline-flex;

    align-items: center;

    justify-content: center;

    gap: 7px;

    transition: 0.25s ease;
}


/* ================= SAVE ================= */

.save-btn {

    background: #198754;

    color: white;

    box-shadow:
        0 5px 12px rgba(25,135,84,0.20);
}


.save-btn:hover {

    background: #157347;

    color: white;

    transform: translateY(-2px);
}


/* ================= RESET ================= */

.reset-btn {

    background: #f1f2f4;

    color: #555;

    border: 1px solid #dedfe2;
}


.reset-btn:hover {

    background: #e3e5e8;

    transform: translateY(-2px);
}


/* ================= BACK ================= */

.back-btn {

    background: #5a2a82;

    color: white;

    box-shadow:
        0 5px 12px rgba(90,42,130,0.20);
}


.back-btn:hover {

    background: #472067;

    color: white;

    transform: translateY(-2px);
}


/* ================= MESSAGE ================= */

.message-area {

    text-align: center;

    margin-top: 15px;

    min-height: 24px;
}


/* ================= FOOTER ================= */

.worker-footer {

    background: #faf8fd;

    border-top: 1px solid #e6ddef;

    text-align: center;

    padding: 12px;

    font-size: 11px;

    color: #877598;
}


/* ================= MOBILE ================= */

@media (max-width: 600px) {

    .worker-body {
        padding: 25px 22px;
    }

    .button-area {
        flex-wrap: wrap;
    }

    .action-btn {
        min-width: 105px;
    }

}

</style>

</head>


<body>


<div class="worker-card">


    <!-- ================= HEADER ================= -->

    <div class="worker-header">

        <div class="worker-icon">

            <i class="fa-solid fa-user-gear"></i>

        </div>

        <h3>Add Worker</h3>

        <p>Create a new worker profile</p>

    </div>


    <!-- ================= BODY ================= -->

    <div class="worker-body">


        <form id="workerForm">


            <!-- Worker Name -->

            <div class="input-group-custom">

                <label class="form-label">
                    Worker Name
                </label>

                <i class="fa-solid fa-user"></i>

                <input
                    type="text"
                    id="name"
                    class="form-control"
                    placeholder="Enter Worker Name"
                    required>

            </div>


            <!-- Mobile Number -->

            <div class="input-group-custom">

                <label class="form-label">
                    Mobile Number
                </label>

                <i class="fa-solid fa-phone"></i>

                <input
                    type="text"
                    id="mobile"
                    class="form-control"
                    placeholder="Enter Mobile Number"
                    required>

            </div>


            <!-- Email -->

            <div class="input-group-custom">

                <label class="form-label">
                    Email Address
                </label>

                <i class="fa-solid fa-envelope"></i>

                <input
                    type="email"
                    id="email"
                    class="form-control"
                    placeholder="Enter Email Address"
                    required>

            </div>


            <!-- Skill -->

            <div class="input-group-custom">

                <label class="form-label">
                    Skill
                </label>

                <i class="fa-solid fa-screwdriver-wrench"></i>

                <input
                    type="text"
                    id="skill"
                    class="form-control"
                    placeholder="Enter Worker Skill"
                    required>

            </div>


            <!-- ================= BUTTONS ================= -->

            <div class="button-area">


                <!-- Save -->

                <button
                    type="button"
                    class="action-btn save-btn"
                    onclick="addWorker()">

                    <i class="fa-solid fa-user-plus"></i>

                    Save Worker

                </button>


                <!-- Reset -->

                <button
                    type="reset"
                    class="action-btn reset-btn">

                    <i class="fa-solid fa-rotate-left"></i>

                    Reset

                </button>


                <!-- Back -->

                <button
                    type="button"
                    class="action-btn back-btn"
                    onclick="window.location.href='AdminDashboard.jsp'">

                    <i class="fa-solid fa-arrow-left"></i>

                    Back

                </button>


            </div>


        </form>


        <!-- Message -->

        <div class="message-area">

            <h5 id="msg" class="text-success"></h5>

        </div>


    </div>


    <!-- ================= FOOTER ================= -->

    <div class="worker-footer">

        Smart Tool Room & Production Management System

    </div>


</div>


<!-- Existing JavaScript — unchanged -->

<script src="js/worker.js"></script>


</body>

</html>