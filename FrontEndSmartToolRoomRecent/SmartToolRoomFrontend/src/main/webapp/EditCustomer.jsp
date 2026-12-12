<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Worker | Smart Tool Room</title>

<!-- Bootstrap -->
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<!-- Font Awesome -->
<link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<style>

/* =====================================================
   PAGE
===================================================== */

body {

    margin: 0;

    min-height: 100vh;

    font-family:
        "Segoe UI",
        Arial,
        sans-serif;

    background:
        radial-gradient(
            circle at top left,
            #eee4ff 0%,
            transparent 35%
        ),

        radial-gradient(
            circle at bottom right,
            #e6d9ff 0%,
            transparent 35%
        ),

        linear-gradient(
            135deg,
            #f8f5ff,
            #f0eaff
        );

    display: flex;

    align-items: center;

    justify-content: center;

    padding: 30px 15px;
}


/* =====================================================
   MAIN CARD
===================================================== */

.edit-card {

    width: 100%;

    max-width: 650px;

    background: #ffffff;

    border-radius: 20px;

    overflow: hidden;

    box-shadow:
        0 18px 45px rgba(55, 25, 90, 0.18);

    border:
        1px solid rgba(120, 70, 190, 0.08);
}


/* =====================================================
   HEADER
===================================================== */

.edit-header {

    background:
        linear-gradient(
            135deg,
            #3b176d,
            #6d28d9,
            #9146ff
        );

    color: white;

    text-align: center;

    padding: 30px 25px;
}


/* Header Icon */

.header-icon {

    width: 58px;

    height: 58px;

    margin: 0 auto 12px;

    border-radius: 50%;

    display: flex;

    align-items: center;

    justify-content: center;

    background:
        rgba(255,255,255,0.16);

    border:
        1px solid rgba(255,255,255,0.30);

    box-shadow:
        0 5px 15px rgba(0,0,0,0.12);
}


.header-icon i {

    font-size: 24px;
}


/* Header Title */

.edit-header h2 {

    margin: 0;

    font-size: 25px;

    font-weight: 700;
}


/* Header Subtitle */

.edit-header p {

    margin: 6px 0 0;

    font-size: 13px;

    opacity: 0.88;
}


/* =====================================================
   FORM AREA
===================================================== */

.form-area {

    padding: 32px 35px 28px;
}


/* Form Group */

.form-group {

    margin-bottom: 21px;
}


/* Label */

.form-label {

    display: block;

    margin-bottom: 8px;

    color: #32145c;

    font-size: 13px;

    font-weight: 600;
}


/* Required */

.required {

    color: #ef4444;
}


/* Input Wrapper */

.input-wrapper {

    position: relative;
}


/* Input Icon */

.input-icon {

    position: absolute;

    left: 15px;

    top: 50%;

    transform: translateY(-50%);

    color: #7c3aed;

    font-size: 14px;

    pointer-events: none;
}


/* Inputs */

.form-control {

    height: 48px;

    border:
        1px solid #ddd1f5;

    border-radius: 10px;

    padding-left: 43px;

    font-size: 14px;

    color: #3d3548;

    background: #fcfaff;

    transition: all 0.25s ease;
}


/* Focus */

.form-control:focus {

    border-color: #7c3aed;

    background: white;

    box-shadow:
        0 0 0 3px rgba(124,58,237,0.10);
}


/* =====================================================
   BUTTON AREA
===================================================== */

.button-area {

    display: flex;

    justify-content: center;

    gap: 10px;

    margin-top: 28px;
}


/* Update Button */

.update-btn {

    border: none;

    border-radius: 9px;

    padding: 11px 20px;

    color: white;

    background:
        linear-gradient(
            135deg,
            #7c3aed,
            #9146ff
        );

    font-size: 13px;

    font-weight: 600;

    box-shadow:
        0 6px 15px rgba(124,58,237,0.22);

    transition: all 0.25s ease;
}


.update-btn:hover {

    color: white;

    transform: translateY(-2px);

    box-shadow:
        0 9px 20px rgba(124,58,237,0.32);
}


/* Back Button */

.back-btn {

    text-decoration: none;

    border-radius: 9px;

    padding: 11px 20px;

    color: #ffffff;

    background: #35145f;

    font-size: 13px;

    font-weight: 600;

    transition: all 0.25s ease;
}


.back-btn:hover {

    color: white;

    background: #4c1d75;

    transform: translateY(-2px);
}


/* =====================================================
   MESSAGE
===================================================== */

#msg {

    text-align: center;

    margin: 18px 0 0;

    font-size: 13px;

    font-weight: 600;
}


/* =====================================================
   FOOTER
===================================================== */

.card-footer {

    text-align: center;

    padding: 14px;

    background: #faf7ff;

    border-top:
        1px solid #eee7f7;

    color: #8a7c9e;

    font-size: 11px;
}


/* =====================================================
   RESPONSIVE
===================================================== */

@media (max-width: 600px) {

    body {

        padding: 15px;
    }

    .form-area {

        padding: 25px 20px;
    }

    .edit-header {

        padding: 25px 15px;
    }

    .button-area {

        flex-direction: column;
    }

    .update-btn,
    .back-btn {

        width: 100%;

        text-align: center;
    }

}

</style>

</head>


<body>


<!-- =====================================================
     EDIT WORKER CARD
===================================================== -->

<div class="edit-card">


    <!-- HEADER -->

    <div class="edit-header">

        <div class="header-icon">

            <i class="fa-solid fa-user-pen"></i>

        </div>


        <h2>

            Edit Worker

        </h2>


        <p>

            Update worker profile information

        </p>

    </div>



    <!-- FORM -->

    <div class="form-area">


        <form id="editWorkerForm">


            <!-- Hidden Worker ID -->

            <input
                type="hidden"
                id="worker_id">


            <!-- WORKER NAME -->

            <div class="form-group">

                <label
                    class="form-label"
                    for="name">

                    Worker Name

                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-user input-icon"></i>

                    <input
                        type="text"
                        id="name"
                        class="form-control"
                        placeholder="Enter worker name">

                </div>

            </div>



            <!-- MOBILE -->

            <div class="form-group">

                <label
                    class="form-label"
                    for="mobile">

                    Mobile Number

                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-phone input-icon"></i>

                    <input
                        type="text"
                        id="mobile"
                        class="form-control"
                        placeholder="Enter mobile number">

                </div>

            </div>



            <!-- EMAIL -->

            <div class="form-group">

                <label
                    class="form-label"
                    for="email">

                    Email Address

                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-envelope input-icon"></i>

                    <input
                        type="email"
                        id="email"
                        class="form-control"
                        placeholder="Enter email address">

                </div>

            </div>



            <!-- SKILL -->

            <div class="form-group">

                <label
                    class="form-label"
                    for="skill">

                    Worker Skill

                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-screwdriver-wrench input-icon"></i>

                    <input
                        type="text"
                        id="skill"
                        class="form-control"
                        placeholder="Enter worker skill">

                </div>

            </div>



            <!-- BUTTONS -->

            <div class="button-area">


                <button
                    type="button"
                    class="update-btn"
                    onclick="updateWorker()">

                    <i class="fa-solid fa-circle-check"></i>

                    &nbsp; Update Worker

                </button>



                <a
                    href="ViewWorker.jsp"
                    class="back-btn">

                    <i class="fa-solid fa-arrow-left"></i>

                    &nbsp; Back

                </a>


            </div>


            <!-- MESSAGE -->

            <p id="msg"></p>


        </form>

    </div>



    <!-- FOOTER -->

    <div class="card-footer">

        Smart Tool Room &amp; Production Management System

    </div>


</div>



<!-- EXISTING JAVASCRIPT -->

<script src="js/worker.js"></script>


</body>

</html>