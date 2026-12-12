
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Generate Invoice | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <style>
        :root {
            --purple: #6538d9;
            --purple-dark: #43209e;
            --blue: #2563eb;
            --text: #172554;
            --muted: #718096;
        }

        * { box-sizing: border-box; }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: "Segoe UI", Arial, sans-serif;
            color: var(--text);
            background:
                radial-gradient(circle at top left, #e9e3ff 0, transparent 35%),
                linear-gradient(135deg, #f5f3ff, #f5f8ff 55%, #fff7ed);
        }

        .top-header {
            padding: 20px 5%;
            color: white;
            background: linear-gradient(115deg, #191536, #4824a8 58%, #713cf0);
            box-shadow: 0 5px 20px rgba(50, 30, 100, .18);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .brand-icon {
            width: 48px;
            height: 48px;
            display: grid;
            place-items: center;
            border-radius: 14px;
            background: rgba(255,255,255,.15);
            border: 1px solid rgba(255,255,255,.25);
            font-size: 25px;
        }

        .brand h2 {
            margin: 0;
            font-size: 23px;
            font-weight: 800;
        }

        .brand p {
            margin: 4px 0 0;
            font-size: 12px;
            opacity: .85;
        }

        .header-tag {
            border: 1px solid rgba(255,255,255,.3);
            background: rgba(255,255,255,.12);
            border-radius: 30px;
            padding: 10px 16px;
            font-size: 13px;
        }

        .main-container {
            max-width: 1050px;
            padding: 0 20px;
            margin: 34px auto 50px;
        }

        .breadcrumb-line {
            font-size: 13px;
            color: var(--muted);
            margin-bottom: 22px;
        }

        .breadcrumb-line i { color: var(--purple); }

        .page-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 25px;
        }

        .page-heading h1 {
            font-size: 30px;
            font-weight: 800;
            margin: 0 0 7px;
            letter-spacing: -.5px;
        }

        .page-heading p {
            margin: 0;
            color: var(--muted);
            font-size: 14px;
        }

        .heading-badge {
            color: var(--purple-dark);
            background: #eee8ff;
            padding: 11px 16px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 700;
        }

        .invoice-card {
            background: #fff;
            border: 1px solid #e7e5f4;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 18px 50px rgba(48, 36, 100, .10);
        }

        .card-accent {
            height: 6px;
            background: linear-gradient(90deg, #6035db, #8b5cf6, #ff9a42);
        }

        .card-content {
            display: grid;
            grid-template-columns: .85fr 1.35fr;
        }

        .intro-panel {
            padding: 36px 30px;
            margin: 20px;
            border-radius: 18px;
            background: linear-gradient(145deg, #f0eaff, #f7f5ff 65%, #fff4e8);
            position: relative;
            overflow: hidden;
            min-height: 400px;
        }

        .intro-icon {
            width: 62px;
            height: 62px;
            display: grid;
            place-items: center;
            color: white;
            border-radius: 18px;
            font-size: 29px;
            background: linear-gradient(135deg, #8255f6, #4a24b8);
            box-shadow: 0 10px 22px rgba(101, 56, 217, .25);
            margin-bottom: 25px;
        }

        .intro-panel h3 {
            font-size: 23px;
            font-weight: 800;
            margin-bottom: 12px;
        }

        .intro-panel > p {
            color: #66708b;
            font-size: 14px;
            line-height: 1.8;
        }

        .workflow-tag {
            display: inline-block;
            margin: 12px 0 22px;
            padding: 9px 12px;
            border-radius: 9px;
            background: #fff0d9;
            color: #a65a00;
            font-size: 11px;
            font-weight: 800;
        }

        .feature {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 15px 0;
            font-size: 13px;
            color: #465476;
        }

        .feature i { color: #6b3ee4; font-size: 16px; }

        .decor-icon {
            position: absolute;
            right: 22px;
            bottom: 12px;
            font-size: 80px;
            color: rgba(101, 56, 217, .09);
        }

        .form-panel { padding: 36px 35px; }

        .form-heading {
            display: flex;
            align-items: center;
            gap: 14px;
            padding-bottom: 22px;
            border-bottom: 1px solid #e9e7f5;
            margin-bottom: 25px;
        }

        .form-heading-icon {
            display: grid;
            place-items: center;
            width: 46px;
            height: 46px;
            border-radius: 13px;
            background: #eee8ff;
            color: var(--purple);
            font-size: 22px;
        }

        .form-heading h3 {
            font-size: 21px;
            font-weight: 800;
            margin: 0 0 5px;
        }

        .form-heading p {
            font-size: 12px;
            color: var(--muted);
            margin: 0;
        }

        .form-label {
            font-size: 13px;
            font-weight: 700;
            margin-bottom: 9px;
        }

        .required { color: #e11d48; }

        .input-group-text {
            color: var(--purple);
            background: #f5f1ff;
            border-color: #ded9f1;
            border-radius: 11px 0 0 11px;
            padding: 0 16px;
        }

        .form-control {
            min-height: 49px;
            border: 1px solid #ded9f1;
            border-radius: 0 11px 11px 0;
            font-size: 14px;
        }

        .form-control:focus {
            border-color: #8055ed;
            box-shadow: 0 0 0 .2rem rgba(101, 56, 217, .12);
        }

        .form-text {
            font-size: 11px;
            color: #8790a7;
            margin-top: 7px;
        }

        .field-block { margin-bottom: 22px; }

        .generate-btn {
            width: 100%;
            min-height: 52px;
            border: 0;
            border-radius: 12px;
            color: white;
            font-size: 14px;
            font-weight: 800;
            background: linear-gradient(105deg, #7443ed, #4d28b8);
            box-shadow: 0 8px 18px rgba(101, 56, 217, .22);
            transition: .2s;
        }

        .generate-btn:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 12px 22px rgba(101, 56, 217, .28);
        }

        .generate-btn:disabled {
            opacity: .7;
            cursor: wait;
            transform: none;
        }

        .secondary-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-top: 22px;
            flex-wrap: wrap;
        }

        .back-btn, .reset-btn {
            padding: 10px 15px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
        }

        .back-btn {
            color: var(--purple-dark);
            background: #f0eaff;
            border: 1px solid #e1d6ff;
        }

        .back-btn:hover { background: #e4d9ff; color: #35137f; }

        .reset-btn {
            color: #536078;
            background: #fff;
            border: 1px solid #dce1eb;
        }

        .reset-btn:hover { background: #f3f5f9; }

        .info-box {
            display: flex;
            gap: 13px;
            margin-top: 26px;
            padding: 17px;
            border: 1px solid #e5ddff;
            border-radius: 13px;
            background: #faf8ff;
            color: #626d87;
            font-size: 13px;
            line-height: 1.7;
        }

        .info-box i { color: var(--purple); font-size: 21px; }
        .info-box strong { color: #2b2450; }

        #message { margin-top: 18px; }
        #message:empty { display: none; }

        .footer {
            text-align: center;
            color: #8a90a5;
            font-size: 12px;
            margin-top: 25px;
        }

        @media(max-width: 760px) {
            .card-content { grid-template-columns: 1fr; }
            .intro-panel { min-height: auto; padding: 26px 23px; }
            .decor-icon { font-size: 60px; }
            .form-panel { padding: 25px 22px; }
            .page-heading h1 { font-size: 25px; }
            .top-header { padding: 17px 20px; }
            .header-tag { display: none; }
            .main-container { margin-top: 24px; }
        }
    </style>
</head>

<body>

<header class="top-header">
    <div class="container-fluid d-flex justify-content-between align-items-center">
        <div class="brand">
            <div class="brand-icon"><i class="bi bi-receipt-cutoff"></i></div>
            <div>
                <h2>Smart Tool Room</h2>
                <p>Production Management System</p>
            </div>
        </div>
        <div class="header-tag">
            <i class="bi bi-shield-check me-2"></i>Invoice Management
        </div>
    </div>
</header>

<main class="main-container">

    <div class="breadcrumb-line">
        <i class="bi bi-house-fill"></i>
        &nbsp; / &nbsp; Finance
        &nbsp; / &nbsp; <strong>Generate Invoice</strong>
    </div>

    <div class="page-heading">
        <div>
            <h1>Generate Invoice</h1>
            <p>Create an invoice for a production job order.</p>
        </div>
        <div class="heading-badge">
            <i class="bi bi-file-earmark-check me-2"></i>Invoice Creation
        </div>
    </div>

    <section class="invoice-card">
        <div class="card-accent"></div>

        <div class="card-content">

            <aside class="intro-panel">
                <div class="intro-icon">
                    <i class="bi bi-receipt"></i>
                </div>

                <h3>Invoice Management</h3>
                <p>
                    Generate an invoice for your production job.
                    Enter the correct job ID and final amount to
                    create an invoice record.
                </p>

                <div class="workflow-tag">
                    <i class="bi bi-lightning-charge-fill me-1"></i>
                    BILLING WORKFLOW
                </div>

                <div class="feature">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Link invoice to a job order</span>
                </div>
                <div class="feature">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Enter the final invoice amount</span>
                </div>
                <div class="feature">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Validate details before submission</span>
                </div>
                <div class="feature">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Receive invoice status feedback</span>
                </div>

                <i class="bi bi-box-seam decor-icon"></i>
            </aside>

            <div class="form-panel">

                <div class="form-heading">
                    <div class="form-heading-icon">
                        <i class="bi bi-clipboard2-check"></i>
                    </div>
                    <div>
                        <h3>Invoice Details</h3>
                        <p>Enter the job and amount information.</p>
                    </div>
                </div>

                <form id="invoiceForm" onsubmit="generateInvoice(event)">

                    <div class="field-block">
                        <label for="jobId" class="form-label">
                            Job ID <span class="required">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">
                                <i class="bi bi-briefcase-fill"></i>
                            </span>
                            <input type="number" id="jobId" name="jobId"
                                   class="form-control"
                                   placeholder="Enter existing job ID"
                                   min="1" step="1" required>
                        </div>
                        <div class="form-text">Enter a valid existing job order ID.</div>
                    </div>

                    <div class="field-block">
                        <label for="amount" class="form-label">
                            Invoice Amount (₹) <span class="required">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text fw-bold">₹</span>
                            <input type="number" id="amount" name="amount"
                                   class="form-control"
                                   placeholder="Enter final invoice amount"
                                   min="0.01" step="0.01" required>
                        </div>
                        <div class="form-text">Amount must be greater than zero.</div>
                    </div>

                    <button type="submit" class="generate-btn" id="generateBtn">
                        <i class="bi bi-check-circle me-2"></i>
                        Generate Invoice
                    </button>

                    <div class="secondary-actions">
                        <a href="javascript:history.back()" class="back-btn">
                            <i class="bi bi-arrow-left"></i> Back
                        </a>

                        <button type="reset" class="reset-btn" id="resetBtn">
                            <i class="bi bi-arrow-counterclockwise"></i> Reset
                        </button>
                    </div>

                </form>

                <div class="info-box">
                    <i class="bi bi-info-circle-fill"></i>
                    <div>
                        <strong>Important Information</strong><br>
                        Verify the Job ID and invoice amount before submitting.
                        The invoice will be sent to the existing backend API.
                    </div>
                </div>

                <div id="message" role="status" aria-live="polite"></div>

            </div>
        </div>
    </section>

    <div class="footer">
        © Smart Tool Room &amp; Production Management System
    </div>
</main>

<script>
    function showMessage(type, message) {
        var messageBox = document.getElementById("message");
        var icon = type === "success"
            ? "bi-check-circle-fill"
            : type === "warning"
                ? "bi-exclamation-triangle-fill"
                : "bi-x-circle-fill";

        messageBox.innerHTML =
            '<div class="alert alert-' + type + ' mb-0" role="alert">' +
            '<i class="bi ' + icon + ' me-2"></i>' +
            message +
            '</div>';
    }

    async function generateInvoice(event) {
        event.preventDefault();

        var jobIdInput = document.getElementById("jobId");
        var amountInput = document.getElementById("amount");
        var generateBtn = document.getElementById("generateBtn");

        var jobId = Number(jobIdInput.value);
        var amount = Number(amountInput.value);

        if (!Number.isInteger(jobId) || jobId <= 0) {
            showMessage("warning", "Please enter a valid positive Job ID.");
            jobIdInput.focus();
            return;
        }

        if (!Number.isFinite(amount) || amount <= 0) {
            showMessage("warning", "Invoice amount must be greater than zero.");
            amountInput.focus();
            return;
        }

        var invoiceData = {
            jobId: jobId,
            amount: amount
        };

        generateBtn.disabled = true;
        generateBtn.innerHTML =
            '<span class="spinner-border spinner-border-sm me-2"></span>' +
            'Generating Invoice...';

        try {
            var response = await fetch("http://localhost:8082/invoice/generate", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(invoiceData)
            });

            var data = await response.text();

            if (!response.ok) {
                throw new Error(data || "HTTP Error: " + response.status);
            }

            showMessage("success", data || "Invoice generated successfully.");
            document.getElementById("invoiceForm").reset();

        } catch (error) {
            console.error("Generate Invoice Error:", error);
            showMessage(
                "danger",
                "Invoice generation failed. " +
                (error.message || "Please check the backend server and try again.")
            );
        } finally {
            generateBtn.disabled = false;
            generateBtn.innerHTML =
                '<i class="bi bi-check-circle me-2"></i>Generate Invoice';
        }
    }

    document.getElementById("resetBtn").addEventListener("click", function () {
        document.getElementById("message").innerHTML = "";
    });
</script>

</body>
</html>
