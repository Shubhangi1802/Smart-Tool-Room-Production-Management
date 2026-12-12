<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Job Report</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f4f7fb;
    font-family:Arial,sans-serif;
}

.report-container{
    max-width:1250px;
    margin:40px auto;
}

.report-header{
    background:linear-gradient(135deg,#0d2b5e,#174ea6);
    color:white;
    padding:25px 30px;
    border-radius:15px 15px 0 0;
}

.report-header h2{
    margin:0;
    font-weight:600;
}

.report-header p{
    margin:6px 0 0;
    opacity:.85;
}

.summary-card{
    background:white;
    border-radius:15px;
    padding:25px;
    margin-top:20px;
    box-shadow:0 4px 15px rgba(0,0,0,.08);
}

.summary-icon{
    width:60px;
    height:60px;
    border-radius:14px;
    background:#e8f0fe;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:27px;
    color:#174ea6;
}

.summary-number{
    font-size:30px;
    font-weight:700;
}

.summary-label{
    color:#777;
}

.table-card{
    background:white;
    margin-top:25px;
    padding:25px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,.08);
}

.table-title{
    font-size:20px;
    font-weight:600;
    margin-bottom:20px;
}

.table thead th{
    background:#0d2b5e;
    color:white;
    padding:14px;
    white-space:nowrap;
}

.table tbody td{
    padding:13px;
    vertical-align:middle;
    white-space:nowrap;
}

.table tbody tr:hover{
    background:#f3f7ff;
}

.job-id{
    color:#174ea6;
    font-weight:700;
}

.status-badge{
    padding:6px 13px;
    border-radius:20px;
    font-size:13px;
    font-weight:600;
}

.back-btn{
    margin-top:20px;
    padding:9px 22px;
    border-radius:8px;
}

</style>

</head>

<body>

<div class="container-fluid report-container">

    <!-- Header -->

    <div class="report-header">

        <h2>
            <i class="fa-solid fa-clipboard-list me-2"></i>
            Job Report
        </h2>

        <p>
            Production job orders and current job status
        </p>

    </div>


    <!-- Total Jobs -->

    <div class="summary-card">

        <div class="d-flex align-items-center gap-3">

            <div class="summary-icon">

                <i class="fa-solid fa-list-check"></i>

            </div>

            <div>

                <div class="summary-label">
                    Total Job Orders
                </div>

                <div class="summary-number" id="totalJobs">
                    0
                </div>

            </div>

        </div>

    </div>


    <!-- Job Details -->

    <div class="table-card">

        <div class="table-title">

            <i class="fa-solid fa-table-list me-2"></i>
            Job Order Details

        </div>


        <div class="table-responsive">

            <table class="table table-hover text-center">

                <thead>

                    <tr>

                        <th>Job ID</th>
                        <th>Customer ID</th>
                        <th>Machine ID</th>
                        <th>Worker ID</th>
                        <th>Job Name</th>
                        <th>Quantity</th>
                        <th>Design File</th>
                        <th>Order Date</th>
                        <th>Status</th>

                    </tr>

                </thead>

                <tbody id="jobReportTable">

                </tbody>

            </table>

        </div>


        <div class="text-center">

            <button type="button"
            class="btn btn-secondary back-btn"
            onclick="window.location.href='AdminDashboard.jsp'">

                <i class="fa-solid fa-arrow-left me-2"></i>
                Back to Dashboard

            </button>

        </div>

    </div>

</div>


<script src="js/JobReport.js"></script>

</body>

</html>