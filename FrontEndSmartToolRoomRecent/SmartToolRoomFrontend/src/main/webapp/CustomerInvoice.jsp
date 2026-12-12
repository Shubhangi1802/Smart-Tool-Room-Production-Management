<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Invoices | Smart Tool Room</title>

<!-- Bootstrap -->
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<!-- Font Awesome -->
<link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<!-- Google Font -->
<link
    href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500;600;700&display=swap"
    rel="stylesheet">


<style>

/* =========================
   GENERAL
========================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Calibri, Arial, sans-serif;
    background: #f7f5fc;
    color: #252525;
}


/* =========================
   SIDEBAR
========================= */

.sidebar {

    position: fixed;

    left: 0;
    top: 0;

    width: 210px;
    height: 100vh;

    background: linear-gradient(
        180deg,
        #5420a8,
        #7b28d8
    );

    color: white;

    padding: 20px 12px;
}


/* Logo */

.logo {

    text-align: center;

    padding-bottom: 22px;

    border-bottom:
        1px solid rgba(255,255,255,0.25);
}


.logo-icon {

    width: 48px;
    height: 48px;

    margin: auto;

    border-radius: 14px;

    background:
        rgba(255,255,255,0.18);

    display: flex;

    align-items: center;
    justify-content: center;

    font-size: 22px;
}


.logo h4 {

    font-family: Montserrat, sans-serif;

    font-size: 17px;

    font-weight: 700;

    margin-top: 10px;
}


.logo p {

    font-size: 12px;

    margin: 0;

    letter-spacing: .5px;
}


/* Menu */

.menu {

    margin-top: 20px;
}


.menu a {

    display: flex;

    align-items: center;

    gap: 13px;

    color: white;

    text-decoration: none;

    padding: 12px;

    margin-bottom: 7px;

    border-radius: 10px;

    font-size: 13px;

    transition: .2s;
}


.menu a:hover {

    background:
        rgba(255,255,255,0.15);
}


.menu a.active {

    background: white;

    color: #5420a8;

    font-weight: 600;
}


.menu a i {

    width: 18px;

    text-align: center;
}


/* =========================
   LOGOUT
========================= */

.logout {

    position: absolute;

    bottom: 20px;

    left: 12px;

    right: 12px;
}


.logout a {

    display: flex;

    align-items: center;

    gap: 12px;

    color: white;

    text-decoration: none;

    padding: 12px;

    background:
        rgba(255,255,255,0.12);

    border-radius: 10px;

    font-size: 13px;
}


.logout a:hover {

    background:
        rgba(255,255,255,0.22);
}


/* =========================
   MAIN
========================= */

.main {

    margin-left: 210px;

    min-height: 100vh;
}


/* =========================
   TOPBAR
========================= */

.topbar {

    height: 64px;

    background: white;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 24px;

    border-bottom:
        1px solid #eee;
}


.topbar-left {

    display: flex;

    align-items: center;

    gap: 12px;
}


.top-icon {

    width: 36px;
    height: 36px;

    background: #f0e7ff;

    color: #6d28d9;

    border-radius: 9px;

    display: flex;

    align-items: center;

    justify-content: center;
}


.topbar h5 {

    margin: 0;

    font-family: Montserrat, sans-serif;

    font-size: 15px;

    font-weight: 700;

    color: #222;
}


.breadcrumb-text {

    font-size: 9px;

    color: #777;
}


/* User */

.user-area {

    display: flex;

    align-items: center;

    gap: 10px;
}


.user-icon {

    width: 38px;
    height: 38px;

    border-radius: 50%;

    background: #7b35d8;

    color: white;

    display: flex;

    align-items: center;

    justify-content: center;
}


.user-text strong {

    display: block;

    font-size: 12px;
}


.user-text span {

    font-size: 9px;

    color: #777;
}


/* =========================
   CONTENT
========================= */

.content {

    padding: 24px;
}


/* =========================
   PAGE BANNER
========================= */

.page-banner {

    background: linear-gradient(
        100deg,
        #eee1ff,
        #b477ed
    );

    border-radius: 15px;

    padding: 20px 25px;

    display: flex;

    align-items: center;

    gap: 18px;

    margin-bottom: 20px;
}


.banner-icon {

    width: 58px;
    height: 58px;

    border-radius: 50%;

    background: #6d28d9;

    color: white;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 23px;
}


.page-banner h2 {

    margin: 0;

    font-family: Montserrat, sans-serif;

    font-size: 22px;

    color: #31105f;
}


.page-banner p {

    margin: 3px 0 0;

    color: #65488a;

    font-size: 13px;
}


/* =========================
   SUMMARY
========================= */

.summary-row {

    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 14px;

    margin-bottom: 18px;
}


.summary-card {

    background: white;

    border-radius: 13px;

    padding: 17px;

    box-shadow:
        0 3px 12px
        rgba(80,40,130,.08);

    display: flex;

    align-items: center;

    justify-content: space-between;
}


.summary-icon {

    width: 44px;
    height: 44px;

    border-radius: 10px;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 18px;
}


.icon-purple {

    background: #eee1ff;

    color: #6d28d9;
}


.icon-orange {

    background: #fff0df;

    color: #f07800;
}


.summary-card h6 {

    margin: 0;

    font-size: 11px;

    color: #777;
}


.summary-card h3 {

    margin: 3px 0 0;

    font-size: 20px;

    font-weight: 700;

    color: #25143e;
}


/* =========================
   TABLE CARD
========================= */

.table-card {

    background: white;

    border-radius: 14px;

    padding: 18px;

    box-shadow:
        0 3px 12px
        rgba(80,40,130,.08);
}


.table-header {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-bottom: 15px;
}


.table-header h4 {

    margin: 0;

    font-family: Montserrat, sans-serif;

    font-size: 16px;

    color: #24143b;
}


.table-header p {

    margin: 4px 0 0;

    font-size: 11px;

    color: #777;
}


.refresh-btn {

    border: none;

    background: #f7f7f7;

    padding: 10px 13px;

    border-radius: 7px;

    font-size: 11px;

    cursor: pointer;
}


.refresh-btn:hover {

    background: #eee1ff;

    color: #6d28d9;
}


/* =========================
   TABLE
========================= */

.table {

    margin-bottom: 0;

    font-size: 11px;
}


.table thead th {

    background:
        linear-gradient(
            90deg,
            #7026d1,
            #7d2bd9
        );

    color: white;

    border: none;

    padding: 12px;

    font-size: 10px;
}


.table tbody td {

    padding: 12px;

    vertical-align: middle;

    border-bottom:
        1px solid #eee;
}


.table tbody tr:hover {

    background: #faf8ff;
}


.invoice-id {

    font-weight: 700;

    color: #5720a9;
}


.job-id {

    color: #444;

    font-weight: 600;
}


.amount {

    font-weight: 700;

    color: #252525;
}


/* =========================
   VIEW BUTTON
========================= */

.view-btn {

    border: none;

    background: #eee1ff;

    color: #6524c0;

    padding: 7px 12px;

    border-radius: 6px;

    font-size: 10px;

    cursor: pointer;
}


.view-btn:hover {

    background: #6d28d9;

    color: white;
}


/* =========================
   LOADING
========================= */

#loading {

    text-align: center;

    padding: 35px;

    color: #777;

    font-size: 12px;
}


/* =========================
   NO INVOICE
========================= */

#noInvoice {

    display: none;

    text-align: center;

    padding: 45px;

    color: #777;
}


#noInvoice i {

    font-size: 40px;

    color: #8b42df;

    margin-bottom: 12px;
}


#noInvoice h5 {

    font-size: 15px;

    color: #333;
}


/* =========================
   MODAL
========================= */

.modal-header {

    background: #6d28d9;

    color: white;
}


.modal-header .btn-close {

    filter:
        brightness(0)
        invert(1);
}


.invoice-detail {

    padding: 12px 0;

    border-bottom:
        1px solid #eee;

    font-size: 14px;
}


.invoice-detail strong {

    color: #5420a8;

    margin-right: 8px;
}


/* =========================
   RESPONSIVE
========================= */

@media(max-width:900px) {

    .summary-row {

        grid-template-columns: 1fr;
    }

}


@media(max-width:700px) {

    .sidebar {

        width: 70px;
    }

    .main {

        margin-left: 70px;
    }

    .logo h4,
    .logo p,
    .menu span {

        display: none;
    }

    .menu a {

        justify-content: center;
    }

}

</style>

</head>


<body>


<!-- =========================
     SIDEBAR
========================= -->

<div class="sidebar">


    <div class="logo">

        <div class="logo-icon">

            <i class="fa-solid fa-user"></i>

        </div>

        <h4>
            Customer Portal
        </h4>

        <p>
            SMART TOOL ROOM
        </p>

    </div>


    <div class="menu">


        <a href="CustomerDashboard.jsp">

            <i class="fa-solid fa-house"></i>

            <span>
                Dashboard
            </span>

        </a>


        <a href="CustomerOrder.jsp">

            <i class="fa-solid fa-calendar"></i>

            <span>
                My Orders
            </span>

        </a>


        <a href="CustomerJobStatus.jsp">

            <i class="fa-solid fa-chart-line"></i>

            <span>
                Job Status
            </span>

        </a>


        <a href="CustomerInvoice.jsp"
           class="active">

            <i class="fa-solid fa-file-invoice"></i>

            <span>
                My Invoices
            </span>

        </a>


        <a href="CustomerPayment.jsp">

            <i class="fa-solid fa-credit-card"></i>

            <span>
                Payments
            </span>

        </a>


        <a href="CustomerProfile.jsp">

            <i class="fa-solid fa-circle-user"></i>

            <span>
                My Profile
            </span>

        </a>


    </div>


    <div class="logout">

        <a href="#"
           onclick="logout(); return false;">

            <i class="fa-solid fa-right-from-bracket"></i>

            <span>
                Logout
            </span>

        </a>

    </div>

</div>


<!-- =========================
     MAIN
========================= -->

<div class="main">


    <!-- TOPBAR -->

    <div class="topbar">


        <div class="topbar-left">


            <div class="top-icon">

                <i class="fa-solid fa-file-invoice"></i>

            </div>


            <div>

                <h5>
                    My Invoices
                </h5>

                <div class="breadcrumb-text">

                    Home &gt; My Invoices

                </div>

            </div>


        </div>


        <div class="user-area">


            <div class="user-icon">

                <i class="fa-solid fa-user"></i>

            </div>


            <div class="user-text">

                <strong id="customerName">
                    Customer
                </strong>

                <span>
                    Customer Account
                </span>

            </div>


        </div>


    </div>


    <!-- CONTENT -->

    <div class="content">


        <!-- PAGE BANNER -->

        <div class="page-banner">


            <div class="banner-icon">

                <i class="fa-solid fa-file-invoice"></i>

            </div>


            <div>

                <h2>
                    My Invoices
                </h2>

                <p>
                    View your generated invoices and billing details
                </p>

            </div>


        </div>


        <!-- SUMMARY -->

        <div class="summary-row">


            <!-- TOTAL INVOICES -->

            <div class="summary-card">


                <div>

                    <h6>
                        Total Invoices
                    </h6>

                    <h3 id="totalInvoices">
                        0
                    </h3>

                </div>


                <div class="summary-icon icon-purple">

                    <i class="fa-solid fa-file-invoice"></i>

                </div>


            </div>


            <!-- TOTAL AMOUNT -->

            <div class="summary-card">


                <div>

                    <h6>
                        Total Amount
                    </h6>

                    <h3>

                        ₹
                        <span id="totalAmount">
                            0.00
                        </span>

                    </h3>

                </div>


                <div class="summary-icon icon-orange">

                    <i class="fa-solid fa-indian-rupee-sign"></i>

                </div>


            </div>


            <!-- STATUS -->

            <div class="summary-card">


                <div>

                    <h6>
                        Invoice Status
                    </h6>

                    <h3>
                        Generated
                    </h3>

                </div>


                <div class="summary-icon icon-purple">

                    <i class="fa-solid fa-circle-check"></i>

                </div>


            </div>


        </div>


        <!-- INVOICE TABLE -->

        <div class="table-card">


            <div class="table-header">


                <div>

                    <h4>

                        <i class="fa-solid fa-file-invoice"></i>

                        Invoice List

                    </h4>


                    <p>
                        View your generated invoices
                    </p>

                </div>


                <button
                    class="refresh-btn"
                    onclick="loadCustomer()">

                    <i class="fa-solid fa-rotate-right"></i>

                    Refresh

                </button>


            </div>


            <!-- LOADING -->

            <div id="loading">

                <i class="fa-solid fa-spinner fa-spin"></i>

                Loading invoices...

            </div>


            <!-- TABLE -->

            <div class="table-responsive">


                <table
                    class="table"
                    id="invoiceTable"
                    style="display:none;">


                    <thead>

                        <tr>

                            <th>
                                Invoice ID
                            </th>

                            <th>
                                Job ID
                            </th>

                            <th>
                                Amount
                            </th>

                            <th>
                                Action
                            </th>

                        </tr>

                    </thead>


                    <tbody id="invoiceBody">

                    </tbody>


                </table>


            </div>


            <!-- NO DATA -->

            <div id="noInvoice">

                <i class="fa-solid fa-file-circle-xmark"></i>

                <h5>
                    No invoices found
                </h5>

                <p>
                    You don't have any invoices yet.
                </p>

            </div>


        </div>


    </div>

</div>


<!-- =========================
     INVOICE MODAL
========================= -->

<div
    class="modal fade"
    id="invoiceModal"
    tabindex="-1">


    <div class="modal-dialog">


        <div class="modal-content">


            <div class="modal-header">


                <h5 class="modal-title">

                    <i class="fa-solid fa-file-invoice"></i>

                    Invoice Details

                </h5>


                <button
                    type="button"
                    class="btn-close"
                    data-bs-dismiss="modal">

                </button>


            </div>


            <div class="modal-body">


                <div class="invoice-detail">

                    <strong>
                        Invoice ID:
                    </strong>

                    <span id="modalInvoiceId">
                    </span>

                </div>


                <div class="invoice-detail">

                    <strong>
                        Job ID:
                    </strong>

                    <span id="modalJobId">
                    </span>

                </div>


                <div class="invoice-detail">

                    <strong>
                        Amount:
                    </strong>

                    ₹
                    <span id="modalAmount">
                    </span>

                </div>


            </div>


        </div>

    </div>

</div>


<!-- Bootstrap JS -->

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>


<!-- =========================
     JAVASCRIPT
========================= -->

<script>


/* =========================
   BACKEND URL
========================= */

var API_BASE_URL =
    "http://localhost:8082";


/* =========================
   PAGE LOAD
========================= */

document.addEventListener(
    "DOMContentLoaded",
    function() {

        loadCustomer();

    }
);


/* =========================
   LOAD CUSTOMER
========================= */

function loadCustomer() {


    var customerUserId =
        sessionStorage.getItem(
            "customerUserId"
        );


    if (!customerUserId) {


        document.getElementById(
            "loading"
        ).innerHTML =

            "Customer session not found. Please login again.";

        return;

    }


    fetch(

        API_BASE_URL +
        "/customer/user/" +
        customerUserId

    )


    .then(function(response) {


        if (!response.ok) {


            throw new Error(

                "Customer API Error: " +
                response.status

            );

        }


        return response.json();


    })


    .then(function(customer) {


        /* Customer Name */

        var customerName =

            customer.customer_name ||

            customer.customerName ||

            "Customer";


        document.getElementById(
            "customerName"
        ).textContent =
            customerName;


        /* Customer ID */

        var customerId =

            customer.customer_id ||

            customer.customerId;


        if (!customerId) {

            throw new Error(
                "Customer ID not found"
            );

        }


        loadInvoices(
            customerId
        );


    })


    .catch(function(error) {


        console.error(error);


        document.getElementById(
            "loading"
        ).innerHTML =

            "Unable to load customer details.";

    });

}


/* =========================
   LOAD INVOICES
========================= */

function loadInvoices(
    customerId
) {


    document.getElementById(
        "loading"
    ).style.display =
        "block";


    document.getElementById(
        "invoiceTable"
    ).style.display =
        "none";


    document.getElementById(
        "noInvoice"
    ).style.display =
        "none";


    fetch(

        API_BASE_URL +
        "/invoice/customer/" +
        customerId

    )


    .then(function(response) {


        if (!response.ok) {


            throw new Error(

                "Invoice API Error: " +
                response.status

            );

        }


        return response.json();


    })


    .then(function(invoices) {


        document.getElementById(
            "loading"
        ).style.display =
            "none";


        /* No invoices */

        if (

            !invoices ||

            invoices.length === 0

        ) {


            document.getElementById(
                "totalInvoices"
            ).textContent =
                "0";


            document.getElementById(
                "totalAmount"
            ).textContent =
                "0.00";


            document.getElementById(
                "noInvoice"
            ).style.display =
                "block";


            return;

        }


        /* Total invoices */

        document.getElementById(
            "totalInvoices"
        ).textContent =
            invoices.length;


        /* Show table */

        document.getElementById(
            "invoiceTable"
        ).style.display =
            "table";


        var body =
            document.getElementById(
                "invoiceBody"
            );


        body.innerHTML = "";


        var totalAmount = 0;


        /* Loop invoices */

        invoices.forEach(
            function(invoice) {


                var amount =
                    Number(
                        invoice.amount || 0
                    );


                totalAmount =
                    totalAmount +
                    amount;


                var row =
                    document.createElement(
                        "tr"
                    );


                /* Invoice ID */

                var invoiceCell =
                    document.createElement(
                        "td"
                    );


                invoiceCell.innerHTML =

                    '<span class="invoice-id">' +

                    'INV-' +

                    invoice.invoiceId +

                    '</span>';


                /* Job ID */

                var jobCell =
                    document.createElement(
                        "td"
                    );


                jobCell.innerHTML =

                    '<span class="job-id">' +

                    'JOB-' +

                    invoice.jobId +

                    '</span>';


                /* Amount */

                var amountCell =
                    document.createElement(
                        "td"
                    );


                amountCell.innerHTML =

                    '<span class="amount">' +

                    '₹ ' +

                    amount.toFixed(2) +

                    '</span>';


                /* Action */

                var actionCell =
                    document.createElement(
                        "td"
                    );


                var viewButton =
                    document.createElement(
                        "button"
                    );


                viewButton.className =
                    "view-btn";


                viewButton.innerHTML =

                    '<i class="fa-solid fa-eye"></i> ' +

                    'View';


                viewButton.onclick =
                    function() {


                        viewInvoice(
                            invoice.invoiceId
                        );


                    };


                actionCell.appendChild(
                    viewButton
                );


                /* Add cells */

                row.appendChild(
                    invoiceCell
                );


                row.appendChild(
                    jobCell
                );


                row.appendChild(
                    amountCell
                );


                row.appendChild(
                    actionCell
                );


                body.appendChild(
                    row
                );


            }
        );


        /* Total amount */

        document.getElementById(
            "totalAmount"
        ).textContent =

            totalAmount.toFixed(2);


    })


    .catch(function(error) {


        console.error(error);


        document.getElementById(
            "loading"
        ).style.display =
            "none";


        document.getElementById(
            "noInvoice"
        ).style.display =
            "block";


        document.getElementById(
            "noInvoice"
        ).innerHTML =

            '<i class="fa-solid fa-triangle-exclamation"></i>' +

            '<h5>Unable to load invoices</h5>' +

            '<p>Please check whether the backend server is running.</p>';


    });

}


/* =========================
   VIEW INVOICE
========================= */

function viewInvoice(
    invoiceId
) {


    fetch(

        API_BASE_URL +
        "/invoice/" +
        invoiceId

    )


    .then(function(response) {


        if (!response.ok) {


            throw new Error(

                "Invoice Details Error: " +
                response.status

            );

        }


        return response.json();


    })


    .then(function(invoice) {


        document.getElementById(
            "modalInvoiceId"
        ).textContent =

            "INV-" +
            invoice.invoiceId;


        document.getElementById(
            "modalJobId"
        ).textContent =

            "JOB-" +
            invoice.jobId;


        document.getElementById(
            "modalAmount"
        ).textContent =

            Number(
                invoice.amount || 0
            ).toFixed(2);


        var modal =

            new bootstrap.Modal(

                document.getElementById(
                    "invoiceModal"
                )

            );


        modal.show();


    })


    .catch(function(error) {


        console.error(error);


        alert(
            "Unable to load invoice details."
        );


    });

}


/* =========================
   LOGOUT
========================= */

function logout() {


    sessionStorage.removeItem(
        "customerUserId"
    );


    sessionStorage.removeItem(
        "customer"
    );


    window.location.href =
        "CustomerLogin.jsp";

}

</script>


</body>

</html>