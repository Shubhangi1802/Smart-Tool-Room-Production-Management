<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Due Amount - Smart Tool Room</title>


<!-- Bootstrap -->

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">


<!-- Font Awesome -->

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<style>

/* ================= BODY ================= */

body{
    margin:0;
    background:#f5f7fb;
    font-family:Arial, Helvetica, sans-serif;
}


/* ================= CONTAINER ================= */

.container{
    max-width:1100px;
    margin:40px auto;
}


/* ================= TITLE ================= */

.title{
    font-size:28px;
    font-weight:bold;
    color:#1c2635;
    margin-bottom:25px;
}

.title i{
    color:#d93661;
}


/* ================= TOTAL BOX ================= */

.total-box{
    background:#fff3f6;
    border-left:5px solid #d93661;
    padding:20px;
    border-radius:8px;
    margin-bottom:25px;
    box-shadow:0 2px 10px rgba(0,0,0,.06);
}

.total-box h5{
    margin:0;
    color:#555;
    font-size:16px;
}

.total-box h3{
    margin:7px 0 0;
    color:#d93661;
    font-weight:bold;
    font-size:27px;
}


/* ================= CARD ================= */

.card{
    border:0;
    border-radius:10px;
    box-shadow:0 2px 10px rgba(0,0,0,.08);
    overflow:hidden;
}

.card-body{
    padding:25px;
}


/* ================= TABLE ================= */

.table{
    margin-bottom:0;
}

.table th{
    background:#082b5c;
    color:white;
    font-size:13px;
    padding:13px;
    vertical-align:middle;
}

.table td{
    font-size:13px;
    padding:13px;
    vertical-align:middle;
}

.table tbody tr:hover{
    background:#f5f8fc;
}


/* ================= DUE AMOUNT ================= */

.due-amount{
    color:#d93661;
    font-weight:bold;
}


/* ================= BACK BUTTON ================= */

.back-button{
    margin-top:20px;
}

.btn-primary{
    background:#0b5ed7;
    border:none;
    padding:9px 18px;
    font-size:13px;
}

.btn-primary:hover{
    background:#084298;
}


/* ================= RESPONSIVE ================= */

@media(max-width:600px){

    .container{
        margin-top:25px;
        padding:0 15px;
    }

    .title{
        font-size:23px;
    }

    .card-body{
        padding:15px;
    }

    .table th,
    .table td{
        font-size:11px;
        padding:9px;
    }

}

</style>

</head>


<body>


<!-- ================= MAIN CONTAINER ================= -->

<div class="container">


    <!-- ================= TITLE ================= -->

    <div class="title">

        <i class="fas fa-indian-rupee-sign me-2"></i>

        Due Amount

    </div>



    <!-- ================= TOTAL DUE ================= -->

    <div class="total-box">

        <h5>
            Total Due Amount
        </h5>

        <h3 id="totalDue">
            ₹ 0.00
        </h3>

    </div>



    <!-- ================= DUE DETAILS CARD ================= -->

    <div class="card">

        <div class="card-body">


            <h5 class="mb-3">

                <i class="fas fa-file-invoice-dollar me-2"></i>

                Invoice Due Details

            </h5>



            <div class="table-responsive">


                <table class="table table-bordered">


                    <thead>

                        <tr>

                            <th>
                                Invoice ID
                            </th>

                            <th>
                                Invoice Amount
                            </th>

                            <th>
                                Paid Amount
                            </th>

                            <th>
                                Due Amount
                            </th>

                        </tr>

                    </thead>



                    <tbody id="dueTableBody">


                        <tr>
                        <td colspan="4"
                                class="text-center text-muted">

                                Loading...

                            </td>

                        </tr>


                    </tbody>


                </table>


            </div>


        </div>

    </div>



    <!-- ================= BACK BUTTON ================= -->

    <div class="back-button">

        <a href="AdminDashboard.jsp"
           class="btn btn-primary">

            <i class="fas fa-arrow-left me-2"></i>

            Back to Dashboard

        </a>

    </div>


</div>



<!-- ================= EXTERNAL JAVASCRIPT ================= -->

<script src="js/ViewDueAmount.js"></script>


</body>

</html>