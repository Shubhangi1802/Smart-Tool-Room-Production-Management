<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>View Customers | Smart Tool Room</title>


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

    padding: 35px 20px;

}


/* =====================================================
   MAIN CONTAINER
===================================================== */

.page-container {

    max-width: 1150px;

    margin: auto;

}


/* =====================================================
   HEADER
===================================================== */

.page-header {

    background:
        linear-gradient(
            135deg,
            #3b176d,
            #6d28d9,
            #9146ff
        );

    border-radius: 18px;

    padding: 25px 30px;

    color: white;

    display: flex;

    align-items: center;

    justify-content: space-between;

    box-shadow:
        0 15px 35px rgba(76, 29, 149, 0.22);

    margin-bottom: 22px;

}


/* Header left */

.header-left {

    display: flex;

    align-items: center;

    gap: 17px;

}


/* Header icon */

.header-icon {

    width: 55px;

    height: 55px;

    border-radius: 14px;

    background:
        rgba(255,255,255,0.17);

    border:
        1px solid rgba(255,255,255,0.25);

    display: flex;

    align-items: center;

    justify-content: center;

}


/* Icon */

.header-icon i {

    font-size: 24px;

}


/* Title */

.page-header h2 {

    margin: 0;

    font-size: 26px;

    font-weight: 700;

}


/* Subtitle */

.page-header p {

    margin: 4px 0 0;

    font-size: 13px;

    opacity: 0.88;

}


/* =====================================================
   BACK BUTTON
===================================================== */

.back-btn {

    text-decoration: none;

    color: white;

    background:
        rgba(255,255,255,0.14);

    border:
        1px solid rgba(255,255,255,0.25);

    padding: 10px 16px;

    border-radius: 9px;

    font-size: 13px;

    font-weight: 600;

    transition: all 0.25s ease;

}


.back-btn:hover {

    color: white;

    background:
        rgba(255,255,255,0.25);

    transform: translateY(-2px);

}


/* =====================================================
   MAIN CARD
===================================================== */

.main-card {

    background: #ffffff;

    border-radius: 18px;

    padding: 25px;

    box-shadow:
        0 15px 40px rgba(55, 25, 90, 0.12);

    border:
        1px solid rgba(120, 70, 190, 0.08);

}


/* =====================================================
   SECTION TITLE
===================================================== */

.section-title {

    display: flex;

    align-items: center;

    gap: 10px;

    margin-bottom: 20px;

}


.section-title .title-icon {

    width: 38px;

    height: 38px;

    border-radius: 10px;

    background: #f0e7ff;

    color: #6d28d9;

    display: flex;

    align-items: center;

    justify-content: center;

}


.section-title h4 {

    margin: 0;

    color: #32145c;

    font-size: 19px;

    font-weight: 700;

}


/* =====================================================
   SEARCH AREA
===================================================== */

.search-area {

    display: flex;

    gap: 10px;

    margin-bottom: 24px;

}


/* Search wrapper */

.search-wrapper {

    position: relative;

    flex: 1;

}


/* Search icon */

.search-icon {

    position: absolute;

    left: 15px;

    top: 50%;

    transform: translateY(-50%);

    color: #7c3aed;

    font-size: 14px;

    pointer-events: none;

}


/* Search input */

#searchId {

    height: 48px;

    width: 100%;

    border:
        1px solid #ddd1f5;

    border-radius: 10px;

    padding-left: 43px;

    font-size: 14px;

    background: #fcfaff;

    outline: none;

    transition: all 0.25s ease;

}


#searchId:focus {

    border-color: #7c3aed;

    background: white;

    box-shadow:
        0 0 0 3px rgba(124,58,237,0.10);

}


/* Search button */

.search-btn {

    height: 48px;

    min-width: 105px;

    border: none;

    border-radius: 10px;

    color: white;

    background:
        linear-gradient(
            135deg,
            #7c3aed,
            #9146ff
        );

    font-size: 13px;

    font-weight: 600;

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 7px;

    box-shadow:
        0 6px 15px rgba(124,58,237,0.22);

    transition: all 0.25s ease;

}


.search-btn:hover {

    color: white;

    transform: translateY(-2px);

    box-shadow:
        0 9px 20px rgba(124,58,237,0.32);

}


/* =====================================================
   DIVIDER
===================================================== */

.custom-divider {

    height: 1px;

    background:
        linear-gradient(
            to right,
            transparent,
            #dfd5ef,
            transparent
        );

    margin-bottom: 22px;

}


/* =====================================================
   TABLE WRAPPER
===================================================== */

.table-wrapper {

    width: 100%;

    overflow-x: auto;

    border:
        1px solid #eee7f7;

    border-radius: 12px;

}


/* =====================================================
   TABLE
===================================================== */

.customer-table {

    width: 100%;

    margin: 0;

    border-collapse: separate;

    border-spacing: 0;

}


/* Table header */

.customer-table thead th {

    background:
        linear-gradient(
            135deg,
            #35145f,
            #5b21b6
        );

    color: white;

    border: none;

    padding: 15px 13px;

    font-size: 13px;

    font-weight: 600;

    white-space: nowrap;

}


/* First header */

.customer-table thead th:first-child {

    border-top-left-radius: 11px;

}


/* Last header */

.customer-table thead th:last-child {

    border-top-right-radius: 11px;

}


/* Table body */

.customer-table tbody td {

    padding: 14px 13px;

    border-bottom:
        1px solid #eee9f5;

    color: #41384d;

    font-size: 13px;

    vertical-align: middle;

}


/* Alternate rows */

.customer-table tbody tr:nth-child(even) {

    background: #fbf9ff;

}


/* Hover */

.customer-table tbody tr {

    transition: all 0.2s ease;

}


.customer-table tbody tr:hover {

    background: #f3edff;

}


/* =====================================================
   ID BADGE
===================================================== */

.customer-table tbody td:first-child {

    color: #6d28d9;

    font-weight: 700;

}


/* =====================================================
   ACTION BUTTONS
===================================================== */

.customer-table .btn {

    border: none;

    border-radius: 7px;

    padding: 7px 11px;

    font-size: 12px;

    font-weight: 600;

    margin-right: 5px;

    transition: all 0.2s ease;

}


.customer-table .btn-success {

    background: #16a34a;

}


.customer-table .btn-danger {

    background: #ef4444;

}


.customer-table .btn:hover {

    transform: translateY(-1px);

    box-shadow:
        0 4px 9px rgba(0,0,0,0.15);

}


/* =====================================================
   FOOTER
===================================================== */

.page-footer {

    text-align: center;

    color: #8a7c9e;

    font-size: 11px;

    margin-top: 20px;

}


/* =====================================================
   RESPONSIVE
===================================================== */

@media (max-width: 700px) {

    body {

        padding: 20px 12px;

    }


    .page-header {

        padding: 20px;

        flex-direction: column;

        align-items: flex-start;

        gap: 15px;

    }


    .back-btn {

        align-self: flex-start;

    }


    .main-card {

        padding: 18px;

    }


    .search-area {

        flex-direction: column;

    }


    .search-btn {

        width: 100%;

    }

}

</style>

</head>


<body>


<div class="page-container">


    <!-- =================================================
         HEADER
    ================================================== -->

    <div class="page-header">


        <div class="header-left">


            <div class="header-icon">

                <i class="fa-solid fa-users"></i>

            </div>


            <div>

                <h2>

                    View Customers

                </h2>


                <p>

                    Manage and view registered customer details

                </p>

            </div>


        </div>



        <!-- Back -->

        <a
            href="AdminDashboard.jsp"
            class="back-btn">

            <i class="fa-solid fa-arrow-left"></i>

            &nbsp; Dashboard

        </a>


    </div>



    <!-- =================================================
         MAIN CARD
    ================================================== -->

    <div class="main-card">


        <!-- Section heading -->

        <div class="section-title">


            <div class="title-icon">

                <i class="fa-solid fa-user-group"></i>

            </div>


            <h4>

                Customer List

            </h4>


        </div>



        <!-- =================================================
             SEARCH
        ================================================== -->

        <div class="search-area">


            <div class="search-wrapper">


                <i class="fa-solid fa-magnifying-glass search-icon"></i>


                <input
                    type="text"
                    id="searchId"
                    placeholder="Enter Customer ID">


            </div>


            <button
                type="button"
                class="search-btn"
                onclick="searchCustomer()">


                <i class="fa-solid fa-magnifying-glass"></i>

                Search


            </button>


        </div>



        <!-- Divider -->

        <div class="custom-divider"></div>



        <!-- =================================================
             CUSTOMER TABLE
        ================================================== -->

        <div class="table-wrapper">


            <table class="customer-table">


                <thead>

                    <tr>

                        <th style="width:10%;">

                            ID

                        </th>


                        <th style="width:25%;">

                            <i class="fa-solid fa-user"></i>

                            &nbsp;Name

                        </th>


                        <th style="width:20%;">

                            <i class="fa-solid fa-phone"></i>

                            &nbsp;Mobile

                        </th>


                        <th style="width:30%;">

                            <i class="fa-solid fa-envelope"></i>

                            &nbsp;Email

                        </th>


                        <th style="width:15%;">

                            <i class="fa-solid fa-gear"></i>

                            &nbsp;Action

                        </th>

                    </tr>

                </thead>



                <tbody id="customerData">

                    <!-- Customer data will load here -->

                </tbody>


            </table>

        </div>


    </div>



    <!-- =================================================
         FOOTER
    ================================================== -->

    <div class="page-footer">

        Smart Tool Room &amp; Production Management System

    </div>


</div>



<!-- =====================================================
     EXISTING CUSTOMER JAVASCRIPT
===================================================== -->

<script src="js/customer.js"></script>


<script>

    viewCustomers();

</script>


</body>

</html>