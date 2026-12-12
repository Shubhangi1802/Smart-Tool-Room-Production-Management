
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Receive Payment | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: "Segoe UI", Arial, sans-serif;
            color: #172554;
            background: linear-gradient(135deg, #f4efff, #f7f8ff, #fff7f0);
        }

        .top-header {
            padding: 18px 5%;
            color: white;
            background: linear-gradient(115deg, #191536, #4824a8, #713cf0);
            box-shadow: 0 5px 20px rgba(50, 30, 100, .15);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-icon {
            width: 46px;
            height: 46px;
            display: grid;
            place-items: center;
            border-radius: 13px;
            background: rgba(255,255,255,.15);
            font-size: 24px;
        }

        .brand h2 {
            margin: 0;
            font-size: 22px;
            font-weight: 800;
        }

        .brand p {
            margin: 3px 0 0;
            font-size: 12px;
            opacity: .85;
        }

        .main-container {
            max-width: 760px;
            padding: 0 20px;
            margin: 38px auto;
        }

        .breadcrumb-line {
            margin-bottom: 22px;
            color: #718096;
            font-size: 13px;
        }

        .breadcrumb-line i {
            color: #6538d9;
        }

        .page-heading {
            margin-bottom: 23px;
        }

        .page-heading h1 {
            margin: 0 0 7px;
            font-size: 30px;
            font-weight: 800;
        }

        .page-heading p {
            margin: 0;
            color: #718096;
            font-size: 14px;
        }

        .payment-card {
            overflow: hidden;
            border: 1px solid #e7e0fa;
            border-radius: 19px;
            background: white;
            box-shadow: 0 18px 45px rgba(48,36,100,.09);
        }

        .card-accent {
            height: 6px;
            background: linear-gradient(90deg, #6035db, #9b6cff, #ff9a42);
        }

        .card-content {
            padding: 30px;
        }

        .section-heading {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 27px;
        }

        .section-icon {
            width: 47px;
            height: 47px;
            display: grid;
            place-items: center;
            flex-shrink: 0;
            border-radius: 14px;
            background: #eee8ff;
            color: #6538d9;
            font-size: 22px;
        }

        .section-heading h3 {
            margin: 0 0 5px;
            font-size: 20px;
            font-weight: 800;
        }

        .section-heading p {
            margin: 0;
            color: #718096;
            font-size: 12px;
        }

        .form-label {
            margin-bottom: 9px;
            font-size: 13px;
            font-weight: 700;
        }

        .required {
            color: #dc3545;
        }

        .form-select,
        .form-control {
            min-height: 48px;
            border: 1px solid #ded9f1;
            border-radius: 10px;
            font-size: 14px;
        }

        .form-select:focus,
        .form-control:focus {
            border-color: #8055ed;
            box-shadow: 0 0 0 .2rem rgba(101,56,217,.12);
        }

        .amount-input {
            background: #f7f3ff;
            font-weight: 800;
        }

        .help-text {
            margin-top: 7px;
            color: #718096;
            font-size: 12px;
            line-height: 1.5;
        }

        .receive-btn {
            width: 100%;
            min-height: 49px;
            border: none;
            border-radius: 10px;
            color: white;
            background: linear-gradient(105deg, #7443ed, #4d28b8);
            font-weight: 800;
            transition: .2s;
        }

        .receive-btn:hover {
            color: white;
            background: #43209e;
        }

        .receive-btn:disabled {
            opacity: .65;
            cursor: not-allowed;
        }

        .back-btn,
        .reset-btn {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 10px 15px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
        }

        .back-btn {
            color: #43209e;
            background: #f0eaff;
            border: 1px solid #e1d6ff;
        }

        .reset-btn {
            color: #536078;
            background: white;
            border: 1px solid #dce1eb;
        }

        .information-box {
            margin-top: 22px;
            padding: 14px;
            border: 1px solid #e6dcff;
            border-radius: 11px;
            background: #f8f5ff;
            color: #62538d;
            font-size: 12px;
            line-height: 1.6;
        }

        .footer {
            margin-top: 25px;
            text-align: center;
            color: #8a90a5;
            font-size: 12px;
        }

        @media (max-width: 600px) {
            .top-header {
                padding: 15px 20px;
            }

            .main-container {
                margin-top: 25px;
            }

            .page-heading h1 {
                font-size: 25px;
            }

            .card-content {
                padding: 22px 18px;
            }
        }
    </style>
</head>

<body>

<header class="top-header">
    <div class="container-fluid d-flex justify-content-between align-items-center">
        <div class="brand">
            <div class="brand-icon">
                <i class="bi bi-tools"></i>
            </div>

            <div>
                <h2>Smart Tool Room</h2>
                <p>Production Management System</p>
            </div>
        </div>

        <span class="small">
            <i class="bi bi-shield-check me-1"></i>
            Payment Management
        </span>
    </div>
</header>

<main class="main-container">

    <div class="breadcrumb-line">
        <i class="bi bi-house-fill"></i>
        &nbsp; / &nbsp; Finance &nbsp; / &nbsp;
        <strong>Receive Payment</strong>
    </div>

    <div class="page-heading">
        <h1>
            <i class="bi bi-credit-card text-primary me-2"></i>
            Receive Payment
        </h1>

        <p>Select an invoice, verify the amount and record the payment.</p>
    </div>

    <section class="payment-card">
        <div class="card-accent"></div>

        <div class="card-content">

            <div class="section-heading">
                <div class="section-icon">
                    <i class="bi bi-cash-coin"></i>
                </div>

                <div>
                    <h3>Payment Details</h3>
                    <p>Complete the information below to receive payment.</p>
                </div>
            </div>

            <form id="paymentForm">

                <div class="mb-4">
                    <label for="invoiceId" class="form-label">
                        Select Invoice <span class="required">*</span>
                    </label>

                    <select id="invoiceId"
                            name="invoiceId"
                            class="form-select"
                            required
                            disabled>
                        <option value="">Loading invoices...</option>
                    </select>

                    <div class="help-text">
                        Choose an invoice to view its job and amount.
                    </div>
                </div>

                <div class="mb-4">
                    <label for="paidAmount" class="form-label">
                        Payment Amount (₹) <span class="required">*</span>
                    </label>

                    <input type="number"
                           id="paidAmount"
                           name="amount"
                           class="form-control amount-input"
                           placeholder="Select an invoice first"
                           min="0.01"
                           step="0.01"
                           required
                           disabled>

                    <div class="help-text">
                        The amount is filled automatically from the invoice.
                    </div>
                </div>

                <div class="mb-4">
                    <label for="paymentMode" class="form-label">
                        Payment Mode <span class="required">*</span>
                    </label>

                    <select id="paymentMode"
                            name="paymentMode"
                            class="form-select"
                            required>
                        <option value="">Select Payment Mode</option>
                        <option value="Cash">Cash</option>
                        <option value="UPI">UPI</option>
                        <option value="Debit Card">Debit Card</option>
                        <option value="Credit Card">Credit Card</option>
                        <option value="Bank Transfer">Bank Transfer</option>
                    </select>
                </div>

                <div id="paymentMessage"
                     class="mt-3"
                     role="status"
                     aria-live="polite"></div>

                <button type="submit"
                        id="receivePaymentBtn"
                        class="receive-btn mt-2">
                    <i class="bi bi-check-circle me-2"></i>
                    Receive Payment
                </button>

                <div class="d-flex justify-content-between align-items-center mt-4">
                    <a href="javascript:history.back()" class="back-btn">
                        <i class="bi bi-arrow-left"></i> Back
                    </a>

                    <button type="reset" id="resetBtn" class="reset-btn">
                        <i class="bi bi-arrow-counterclockwise"></i> Reset
                    </button>
                </div>

                <div class="information-box">
                    <strong>
                        <i class="bi bi-shield-check me-1"></i>
                        Payment information
                    </strong>
                    <br>
                    Please verify the invoice and amount before submitting.
                </div>

            </form>
        </div>
    </section>

    <div class="footer">
        © Smart Tool Room &amp; Production Management System
    </div>

</main>

<!-- Load this file only once -->
<script src="${pageContext.request.contextPath}/js/AddPayment.js?v=2"></script>

</body>
</html>
