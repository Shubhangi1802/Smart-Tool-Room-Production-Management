<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>View Workers | Smart Tool Room</title>

<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<!-- Font Awesome -->
<link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<style>

/* =========================================
   BODY
========================================= */

body {

    margin: 0;

    min-height: 100vh;

    font-family: "Segoe UI", Arial, sans-serif;

    background:
        radial-gradient(
            circle at top left,
            #eadcff 0%,
            transparent 35%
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

    padding: 35px 20px;
}


/* =========================================
   MAIN CARD
========================================= */

.worker-card {

    width: 100%;

    max-width: 1200px;

    margin: auto;

    background: #ffffff;

    border-radius: 18px;

    overflow: hidden;

    border: 1px solid #eee5fa;

    box-shadow:
        0 15px 40px rgba(65, 30, 110, 0.16);

}


/* =========================================
   HEADER
========================================= */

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

    padding: 24px 20px;

}


.header-icon {

    width: 55px;

    height: 55px;

    margin: 0 auto 9px;

    border-radius: 50%;

    display: flex;

    align-items: center;

    justify-content: center;

    background: rgba(255,255,255,0.15);

    border: 1px solid rgba(255,255,255,0.3);

}


.header-icon i {

    font-size: 23px;

}


.worker-header h3 {

    margin: 0;

    font-size: 25px;

    font-weight: 700;

}


.worker-header p {

    margin: 5px 0 0;

    font-size: 13px;

    opacity: 0.9;

}


/* =========================================
   TABLE AREA
========================================= */

.table-area {

    padding: 25px 25px 20px;

}


/* =========================================
   TABLE
========================================= */

.worker-table {

    width: 100%;

    border-collapse: separate;

    border-spacing: 0;

    overflow: hidden;

    border-radius: 10px;

    border: 1px solid #e5dcef;

}


/* Table Header */

.worker-table thead th {

    background:
        linear-gradient(
            135deg,
            #35145f,
            #54208b
        );

    color: white;

    padding: 15px 12px;

    font-size: 13px;

    font-weight: 600;

    text-align: center;

    border: none;

    white-space: nowrap;

}


/* Table Body */

.worker-table tbody td {

    padding: 13px 10px;

    font-size: 13px;

    color: #3c3345;

    text-align: center;

    vertical-align: middle;

    border-bottom: 1px solid #eee8f5;

    background: #ffffff;

}


/* Alternate Rows */

.worker-table tbody tr:nth-child(even) td {

    background: #faf8ff;

}


/* Hover */

.worker-table tbody tr:hover td {

    background: #f1eaff;

    transition: 0.2s ease;

}


/* Last Row */

.worker-table tbody tr:last-child td {

    border-bottom: none;

}


/* =========================================
   WORKER ID
========================================= */

.worker-id {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    width: 32px;

    height: 32px;

    border-radius: 50%;

    background: #ede4ff;

    color: #5b21b6;

    font-weight: 700;

    font-size: 12px;

}


/* =========================================
   NAME
========================================= */

.worker-name {

    font-weight: 600;

    color: #35145f;

}


/* =========================================
   SKILL BADGE
========================================= */

.skill-badge {

    display: inline-block;

    padding: 6px 12px;

    border-radius: 20px;

    background: #eee7ff;

    color: #5b21b6;

    font-size: 11px;

    font-weight: 600;

}


/* =========================================
   ACTION BUTTONS
========================================= */

.action-buttons {

    display: flex;

    justify-content: center;

    align-items: center;

    gap: 6px;

    flex-wrap: wrap;

}


/* Common Button */

.action-btn {

    border: none;

    border-radius: 6px;

    padding: 7px 10px;

    font-size: 11px;

    font-weight: 600;

    color: white;

    transition: all 0.2s ease;

}


/* Edit */

.edit-btn {

    background: #198754;

}


/* Delete */

.delete-btn {

    background: #dc3545;

}


/* Assign */

.assign-btn {

    background: #f0a500;

    color: #2d2200;

}


/* Hover */

.action-btn:hover {

    transform: translateY(-2px);

    box-shadow:
        0 4px 10px rgba(0,0,0,0.15);

}


/* =========================================
   EMPTY DATA
========================================= */

.no-worker {

    padding: 35px !important;

    color: #8b7c9e !important;

    font-style: italic;

}


/* =========================================
   BACK BUTTON
========================================= */

.back-area {

    text-align: center;

    padding: 5px 0 25px;

}


.back-btn {

    border: none;

    border-radius: 8px;

    padding: 10px 23px;

    background: #45206b;

    color: white;

    font-size: 13px;

    font-weight: 600;

    transition: 0.25s ease;

}


.back-btn:hover {

    background: #5d2b8b;

    color: white;

    transform: translateY(-2px);

    box-shadow:
        0 5px 12px rgba(69,32,107,0.25);

}


/* =========================================
   FOOTER
========================================= */

.card-footer {

    text-align: center;

    padding: 12px;

    background: #faf8ff;

    border-top: 1px solid #eee7f7;

    color: #8b7c9e;

    font-size: 11px;

}


/* =========================================
   RESPONSIVE
========================================= */

@media (max-width: 900px) {

    .table-area {

        overflow-x: auto;

    }

    .worker-table {

        min-width: 850px;

    }

}


@media (max-width: 600px) {

    body {

        padding: 15px;

    }

    .worker-header h3 {

        font-size: 21px;

    }

}

</style>

</head>


<body>


<!-- =========================================
     MAIN CARD
========================================= -->

<div class="worker-card">


    <!-- HEADER -->

    <div class="worker-header">

        <div class="header-icon">

            <i class="fa-solid fa-users"></i>

        </div>

        <h3>View Workers</h3>

        <p>
            Manage and view all worker information
        </p>

    </div>



    <!-- TABLE -->

    <div class="table-area">

        <div class="table-responsive">

            <table
                class="worker-table">

                <thead>

                    <tr>

                        <th>
                            <i class="fa-solid fa-id-card"></i>
                            &nbsp;Worker ID
                        </th>

                        <th>
                            <i class="fa-solid fa-user"></i>
                            &nbsp;Name
                        </th>

                        <th>
                            <i class="fa-solid fa-phone"></i>
                            &nbsp;Mobile
                        </th>

                        <th>
                            <i class="fa-solid fa-envelope"></i>
                            &nbsp;Email
                        </th>

                        <th>
                            <i class="fa-solid fa-screwdriver-wrench"></i>
                            &nbsp;Skill
                        </th>

                        <th>
                            <i class="fa-solid fa-gear"></i>
                            &nbsp;Action
                        </th>

                    </tr>

                </thead>


                <tbody id="workerData">

                </tbody>

            </table>

        </div>

    </div>



    <!-- BACK BUTTON -->

    <div class="back-area">

        <button
            class="back-btn"
            onclick="window.location.href='AdminDashboard.jsp'">

            <i class="fa-solid fa-arrow-left"></i>

            &nbsp; Back to Dashboard

        </button>

    </div>



    <!-- FOOTER -->

    <div class="card-footer">

        Smart Tool Room &amp; Production Management System

    </div>


</div>



<!-- =========================================
     EXISTING JAVASCRIPT
     NO FUNCTIONALITY CHANGE
========================================= -->

<script src="js/worker.js?v=1"></script>

<script>

    console.log("editWorker:", typeof editWorker);

    console.log("deleteWorker:", typeof deleteWorker);

    viewWorkers();

</script>


</body>

</html>