<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Edit Worker | Smart Tool Room</title>

<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<!-- Font Awesome -->
<link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<style>

/* ===============================
   BODY
================================ */

body {

    margin: 0;

    min-height: 100vh;

    font-family: "Segoe UI", Arial, sans-serif;

    background:
        radial-gradient(
            circle at top left,
            #eadcff 0%,
            transparent 38%
        ),
        radial-gradient(
            circle at bottom right,
            #dfd0ff 0%,
            transparent 40%
        ),
        linear-gradient(
            135deg,
            #f8f5ff,
            #eee7ff
        );

    display: flex;

    align-items: center;

    justify-content: center;

    padding: 35px 15px;
}


/* ===============================
   MAIN CARD
================================ */

.worker-card {

    width: 100%;

    max-width: 650px;

    background: #ffffff;

    border-radius: 18px;

    overflow: hidden;

    box-shadow:
        0 15px 40px rgba(65, 30, 110, 0.18);

    border: 1px solid #eee5fa;
}


/* ===============================
   HEADER
================================ */

.worker-header {

    background:
        linear-gradient(
            135deg,
            #4b1d7a,
            #6d28d9,
            #8b3ff2
        );

    color: white;

    text-align: center;

    padding: 25px 20px;
}


/* Header Icon */

.header-icon {

    width: 58px;

    height: 58px;

    margin: 0 auto 10px;

    border-radius: 50%;

    display: flex;

    align-items: center;

    justify-content: center;

    background: rgba(255,255,255,0.15);

    border: 1px solid rgba(255,255,255,0.35);

}


.header-icon i {

    font-size: 24px;

}


/* Header Title */

.worker-header h3 {

    margin: 0;

    font-size: 25px;

    font-weight: 700;

}


/* Header Subtitle */

.worker-header p {

    margin: 5px 0 0;

    font-size: 13px;

    opacity: 0.9;

}


/* ===============================
   FORM AREA
================================ */

.form-area {

    padding: 30px 35px 28px;

}


/* ===============================
   FORM GROUP
================================ */

.form-group {

    margin-bottom: 20px;

}


/* Label */

.form-label {

    display: block;

    margin-bottom: 7px;

    color: #35145f;

    font-size: 13px;

    font-weight: 600;

}


/* Required */

.required {

    color: #ef4444;

}


/* ===============================
   INPUT WRAPPER
================================ */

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

    z-index: 2;

}


/* ===============================
   INPUT
================================ */

.form-control {

    height: 48px;

    border-radius: 9px;

    border: 1px solid #ddd0f3;

    background: #fcfaff;

    padding-left: 43px;

    font-size: 14px;

    color: #333;

    transition: all 0.25s ease;

}


/* Hover */

.form-control:hover {

    border-color: #b99add;

}


/* Focus */

.form-control:focus {

    background: #ffffff;

    border-color: #7c3aed;

    box-shadow:
        0 0 0 3px rgba(124,58,237,0.10);

    outline: none;

}


/* ===============================
   BUTTON AREA
================================ */

.button-area {

    display: flex;

    justify-content: center;

    gap: 10px;

    margin-top: 25px;

}


/* Update Button */

.update-btn {

    border: none;

    border-radius: 8px;

    padding: 11px 22px;

    color: white;

    background:
        linear-gradient(
            135deg,
            #6d28d9,
            #8b3ff2
        );

    font-size: 13px;

    font-weight: 600;

    box-shadow:
        0 5px 14px rgba(109,40,217,0.25);

    transition: 0.25s ease;

}


/* Update Hover */

.update-btn:hover {

    color: white;

    transform: translateY(-2px);

    box-shadow:
        0 8px 18px rgba(109,40,217,0.32);

}


/* Back Button */

.back-btn {

    border: none;

    border-radius: 8px;

    padding: 11px 22px;

    color: white;

    background: #45206b;

    font-size: 13px;

    font-weight: 600;

    text-decoration: none;

    transition: 0.25s ease;

}


.back-btn:hover {

    color: white;

    background: #5a2887;

    transform: translateY(-2px);

}


/* ===============================
   MESSAGE
================================ */

#msg {

    text-align: center;

    margin-top: 15px;

    font-size: 13px;

    font-weight: 600;

}


/* ===============================
   FOOTER
================================ */

.card-footer {

    text-align: center;

    padding: 13px;

    background: #faf8ff;

    border-top: 1px solid #eee7f7;

    color: #8b7c9e;

    font-size: 11px;

}


/* ===============================
   RESPONSIVE
================================ */

@media (max-width: 600px) {

    body {

        padding: 15px;

    }

    .form-area {

        padding: 25px 20px;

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


<!-- =================================
     MAIN CARD
================================= -->

<div class="worker-card">


    <!-- HEADER -->

    <div class="worker-header">

        <div class="header-icon">

            <i class="fa-solid fa-user-pen"></i>

        </div>

        <h3>Edit Worker</h3>

        <p>
            Update worker profile information
        </p>

    </div>



    <!-- FORM -->

    <div class="form-area">

        <form id="workerForm">


            <!-- Hidden Worker ID -->

            <input
                type="hidden"
                id="worker_id">



            <!-- Worker Name -->

            <div class="form-group">

                <label class="form-label">

                    Worker Name
                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-user input-icon"></i>

                    <input
                        type="text"
                        id="name"
                        class="form-control"
                        placeholder="Enter Worker Name"
                        required>

                </div>

            </div>



            <!-- Mobile Number -->

            <div class="form-group">

                <label class="form-label">

                    Mobile Number
                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-phone input-icon"></i>

                    <input
                        type="text"
                        id="mobile"
                        class="form-control"
                        placeholder="Enter Mobile Number"
                        required>

                </div>

            </div>



            <!-- Email -->

            <div class="form-group">

                <label class="form-label">

                    Email Address
                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-envelope input-icon"></i>

                    <input
                        type="email"
                        id="email"
                        class="form-control"
                        placeholder="Enter Email Address"
                        required>

                </div>

            </div>



            <!-- Skill -->

            <div class="form-group">

                <label class="form-label">

                    Worker Skill
                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-screwdriver-wrench input-icon"></i>

                    <input
                        type="text"
                        id="skill"
                        class="form-control"
                        placeholder="Enter Worker Skill"
                        required>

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



                <button
                    type="button"
                    class="back-btn"
                    onclick="window.location.href='ViewWorker.jsp'">

                    <i class="fa-solid fa-arrow-left"></i>

                    &nbsp; Back

                </button>


            </div>


        </form>


        <!-- Message -->

        <div class="text-center">

            <h6
                id="msg"
                class="text-success">
            </h6>

        </div>

    </div>



    <!-- FOOTER -->

    <div class="card-footer">

        Smart Tool Room &amp; Production Management System

    </div>


</div>



<!-- =================================
     EXISTING JAVASCRIPT
     NO CHANGE
================================= -->

<script src="js/worker.js"></script>


<script>

let params =
    new URLSearchParams(window.location.search);

let id =
    params.get("id");


fetch("http://localhost:8082/worker/search/" + id)

.then(response => response.json())

.then(worker => {

    console.log(worker);

    document.getElementById("worker_id").value =
        worker.worker_id;

    document.getElementById("name").value =
        worker.name;

    document.getElementById("mobile").value =
        worker.mobile;

    document.getElementById("email").value =
        worker.email;

    document.getElementById("skill").value =
        worker.skill;

});

</script>


</body>

</html>