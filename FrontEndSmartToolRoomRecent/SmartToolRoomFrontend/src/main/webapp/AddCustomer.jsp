<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Add Customer | Smart Tool Room</title>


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

    background:
        radial-gradient(
            circle at top left,
            #eee4ff 0%,
            transparent 35%
        ),

        radial-gradient(
            circle at bottom right,
            #e5d7ff 0%,
            transparent 35%
        ),

        linear-gradient(
            135deg,
            #f8f5ff,
            #f0eaff
        );

    font-family:
        "Segoe UI",
        Arial,
        sans-serif;

    display: flex;

    align-items: center;

    justify-content: center;

    padding: 25px;
}


/* =====================================================
   MAIN CARD
===================================================== */

.customer-card {

    width: 540px;

    max-width: 100%;

    background: #ffffff;

    border-radius: 20px;

    overflow: hidden;

    border: 1px solid rgba(120, 70, 190, 0.10);

    box-shadow:
        0 20px 50px rgba(75, 35, 120, 0.18);

    animation: cardAppear 0.5s ease;

}


/* =====================================================
   CARD ANIMATION
===================================================== */

@keyframes cardAppear {

    from {

        opacity: 0;

        transform: translateY(25px);

    }

    to {

        opacity: 1;

        transform: translateY(0);

    }

}


/* =====================================================
   HEADER
===================================================== */

.customer-header {

    background:
        linear-gradient(
            135deg,
            #3b176d,
            #6d28d9,
            #9146ff
        );

    color: white;

    text-align: center;

    padding: 29px 25px 28px;

}


/* Header icon circle */

.customer-icon {

    width: 62px;

    height: 62px;

    margin: 0 auto 13px;

    border-radius: 50%;

    display: flex;

    align-items: center;

    justify-content: center;

    background:
        rgba(255,255,255,0.18);

    border:
        1px solid rgba(255,255,255,0.35);

    box-shadow:
        0 8px 20px rgba(0,0,0,0.15);

}


/* Header Font Awesome icon */

.customer-icon i {

    font-size: 28px;

    color: #ffffff;

}


/* Header title */

.customer-header h2 {

    margin: 0;

    font-size: 27px;

    font-weight: 700;

}


/* Header subtitle */

.customer-header p {

    margin: 7px 0 0;

    font-size: 13px;

    opacity: 0.9;

}


/* =====================================================
   FORM BODY
===================================================== */

.customer-body {

    padding: 32px 34px 28px;

}


/* =====================================================
   FORM GROUP
===================================================== */

.input-group-custom {

    margin-bottom: 21px;

}


/* =====================================================
   LABEL
===================================================== */

.form-label {

    display: block;

    color: #32145c;

    font-weight: 600;

    font-size: 14px;

    margin-bottom: 8px;

}


.required {

    color: #ef4444;

}


/* =====================================================
   INPUT WRAPPER
   IMPORTANT FOR ICON ALIGNMENT
===================================================== */

.input-wrapper {

    position: relative;

    width: 100%;

}


/* =====================================================
   FONT AWESOME INPUT ICON
===================================================== */

.input-wrapper .input-icon {

    position: absolute;

    left: 16px;

    top: 50%;

    transform: translateY(-50%);

    color: #7c3aed;

    font-size: 15px;

    width: 18px;

    text-align: center;

    z-index: 5;

    pointer-events: none;

}


/* =====================================================
   INPUT
===================================================== */

.custom-input {

    width: 100%;

    height: 50px;

    border: 1px solid #ddd1f5;

    border-radius: 10px;

    padding:
        0 15px 0 45px;

    font-size: 14px;

    color: #333;

    background: #fcfaff;

    outline: none;

    transition: all 0.25s ease;

}


/* Placeholder */

.custom-input::placeholder {

    color: #9b93aa;

}


/* Input focus */

.custom-input:focus {

    border-color: #7c3aed;

    background: #ffffff;

    box-shadow:
        0 0 0 3px
        rgba(124,58,237,0.12);

}


/* Icon changes slightly on focus */

.input-wrapper:focus-within .input-icon {

    color: #6d28d9;

}


/* =====================================================
   BUTTON AREA
===================================================== */

.button-area {

    display: flex;

    justify-content: center;

    align-items: center;

    gap: 9px;

    margin-top: 28px;

}


/* =====================================================
   COMMON BUTTON
===================================================== */

.btn-custom {

    height: 44px;

    border: none;

    border-radius: 9px;

    padding: 0 17px;

    font-size: 13px;

    font-weight: 600;

    display: inline-flex;

    align-items: center;

    justify-content: center;

    gap: 7px;

    line-height: 1;

    transition: all 0.25s ease;

}


/* =====================================================
   SAVE
===================================================== */

.btn-save {

    min-width: 128px;

    color: white;

    background:
        linear-gradient(
            135deg,
            #7c3aed,
            #9146ff
        );

    box-shadow:
        0 6px 15px
        rgba(124,58,237,0.25);

}


.btn-save:hover {

    color: white;

    transform: translateY(-2px);

    box-shadow:
        0 9px 20px
        rgba(124,58,237,0.35);

}


.btn-save i {

    font-size: 13px;

}


/* =====================================================
   RESET
===================================================== */

.btn-reset {

    min-width: 80px;

    color: #555;

    background: #f1eff5;

}


.btn-reset:hover {

    color: #444;

    background: #e7e3ed;

    transform: translateY(-2px);

}


/* =====================================================
   BACK
===================================================== */

.btn-back {

    min-width: 78px;

    color: white;

    background: #35145f;

}


.btn-back:hover {

    color: white;

    background: #291047;

    transform: translateY(-2px);

}


/* =====================================================
   SUCCESS MESSAGE
===================================================== */

#msg {

    min-height: 22px;

    margin: 13px 0 0;

    color: #198754 !important;

    font-size: 13px;

    font-weight: 600;

    text-align: center;

}


/* =====================================================
   FOOTER
===================================================== */

.customer-footer {

    text-align: center;

    padding: 13px;

    background: #faf8ff;

    border-top: 1px solid #eee8f8;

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


    .customer-card {

        width: 100%;

    }


    .customer-body {

        padding: 28px 22px 22px;

    }


    .customer-header h2 {

        font-size: 24px;

    }


    .button-area {

        flex-wrap: wrap;

    }

}

</style>

</head>


<body>


<!-- =====================================================
     CUSTOMER CARD
===================================================== -->

<div class="customer-card">


    <!-- =================================================
         HEADER
    ================================================== -->

    <div class="customer-header">


        <div class="customer-icon">

            <i class="fa-solid fa-user-plus"></i>

        </div>


        <h2>

            Add Customer

        </h2>


        <p>

            Create a new customer profile

        </p>


    </div>



    <!-- =================================================
         FORM
    ================================================== -->

    <div class="customer-body">


        <form id="customerForm">


            <!-- =========================================
                 CUSTOMER NAME
            ========================================== -->

            <div class="input-group-custom">


                <label class="form-label">

                    Customer Name

                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-user input-icon"></i>


                    <input
                        type="text"
                        id="name"
                        class="custom-input"
                        placeholder="Enter customer name"
                        required>

                </div>


            </div>



            <!-- =========================================
                 MOBILE NUMBER
            ========================================== -->

            <div class="input-group-custom">


                <label class="form-label">

                    Mobile Number

                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-phone input-icon"></i>


                    <input
                        type="text"
                        id="mobile"
                        class="custom-input"
                        placeholder="Enter mobile number"
                        required>

                </div>


            </div>



            <!-- =========================================
                 EMAIL
            ========================================== -->

            <div class="input-group-custom">


                <label class="form-label">

                    Email Address

                    <span class="required">*</span>

                </label>


                <div class="input-wrapper">

                    <i class="fa-solid fa-envelope input-icon"></i>


                    <input
                        type="email"
                        id="email"
                        class="custom-input"
                        placeholder="Enter email address"
                        required>

                </div>


            </div>



            <!-- =========================================
                 BUTTONS
            ========================================== -->

            <div class="button-area">


                <!-- SAVE -->

                <button
                    type="button"
                    class="btn-custom btn-save"
                    onclick="addCustomer()">

                    <i class="fa-solid fa-circle-check"></i>

                    <span>

                        Save Customer

                    </span>

                </button>



                <!-- RESET -->

                <button
                    type="reset"
                    class="btn-custom btn-reset">

                    <i class="fa-solid fa-rotate-left"></i>

                    <span>

                        Reset

                    </span>

                </button>



                <!-- BACK -->

                <button
                    type="button"
                    class="btn-custom btn-back"
                    onclick="window.location.href='AdminDashboard.jsp'">

                    <i class="fa-solid fa-arrow-left"></i>

                    <span>

                        Back

                    </span>

                </button>


            </div>


        </form>



        <!-- =================================================
             SUCCESS / ERROR MESSAGE
        ================================================== -->

        <div class="text-center">

            <h5 id="msg"></h5>

        </div>


    </div>



    <!-- =================================================
         FOOTER
    ================================================== -->

    <div class="customer-footer">

        Smart Tool Room &amp; Production Management System

    </div>


</div>



<!-- =====================================================
     EXISTING WORKING JAVASCRIPT
===================================================== -->

<script src="js/customer.js"></script>


</body>

</html>