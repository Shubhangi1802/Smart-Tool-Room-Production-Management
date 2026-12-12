
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>View Invoice | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

<style>
:root {
    --purple: #6538d9;
    --dark-purple: #43209e;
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
        radial-gradient(circle at top left, #e9e3ff, transparent 35%),
        linear-gradient(135deg, #f5f3ff, #f5f8ff 60%, #fff7ed);
}

.top-header {
    padding: 19px 5%;
    color: white;
    background: linear-gradient(115deg, #191536, #4824a8 58%, #713cf0);
    box-shadow: 0 5px 20px rgba(50,30,100,.18);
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
    padding: 10px 16px;
    border: 1px solid rgba(255,255,255,.3);
    border-radius: 30px;
    background: rgba(255,255,255,.12);
    font-size: 13px;
}

.main-container {
    max-width: 1050px;
    padding: 0 20px;
    margin: 35px auto 50px;
}

.breadcrumb-line {
    margin-bottom: 22px;
    font-size: 13px;
    color: var(--muted);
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
    margin: 0 0 7px;
    font-size: 30px;
    font-weight: 800;
}

.page-heading p {
    margin: 0;
    color: var(--muted);
    font-size: 14px;
}

.heading-badge {
    padding: 11px 16px;
    border-radius: 12px;
    color: var(--dark-purple);
    background: #eee8ff;
    font-size: 13px;
    font-weight: 700;
}

.search-card, .invoice-card {
    overflow: hidden;
    background: white;
    border: 1px solid #e7e5f4;
    border-radius: 20px;
    box-shadow: 0 18px 45px rgba(48,36,100,.09);
}

.card-accent {
    height: 6px;
    background: linear-gradient(90deg, #6035db, #8b5cf6, #ff9a42);
}

.search-content { padding: 30px; }

.section-heading {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-bottom: 25px;
}

.section-icon {
    display: grid;
    place-items: center;
    width: 48px;
    height: 48px;
    border-radius: 14px;
    background: #eee8ff;
    color: var(--purple);
    font-size: 22px;
}

.section-heading h3 {
    margin: 0 0 5px;
    font-size: 21px;
    font-weight: 800;
}

.section-heading p {
    margin: 0;
    color: var(--muted);
    font-size: 12px;
}

.form-label {
    font-size: 13px;
    font-weight: 700;
    margin-bottom: 9px;
}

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
    box-shadow: 0 0 0 .2rem rgba(101,56,217,.12);
}

.view-btn {
    width: 100%;
    min-height: 49px;
    border: 0;
    border-radius: 11px;
    color: white;
    background: linear-gradient(105deg, #7443ed, #4d28b8);
    font-weight: 800;
    transition: .2s;
}

.view-btn:hover {
    color: white;
    transform: translateY(-2px);
    box-shadow: 0 8px 18px rgba(101,56,217,.22);
}

.view-btn:disabled { opacity: .7; }

.actions {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    flex-wrap: wrap;
    margin-top: 22px;
}

.back-btn, .reset-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 15px;
    border-radius: 10px;
    font-size: 13px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
}

.back-btn {
    color: var(--dark-purple);
    background: #f0eaff;
    border: 1px solid #e1d6ff;
}

.back-btn:hover {
    color: #35137f;
    background: #e4d9ff;
}

.reset-btn {
    color: #536078;
    background: white;
    border: 1px solid #dce1eb;
}

.reset-btn:hover { background: #f3f5f9; }

#message:empty { display: none; }

#invoiceDetails {
    display: none;
    margin-top: 28px;
}

.invoice-content { padding: 35px; }

.invoice-heading { text-align: center; }

.invoice-logo {
    width: 65px;
    height: 65px;
    display: grid;
    place-items: center;
    margin: 0 auto 12px;
    border-radius: 18px;
    background: #eee8ff;
    color: var(--purple);
    font-size: 34px;
}

.invoice-heading h2 {
    margin: 0;
    font-weight: 900;
    letter-spacing: 2px;
}

.invoice-heading p {
    margin-top: 8px;
    color: var(--muted);
    font-size: 13px;
}

.invoice-line {
    border-top: 2px solid #7045e8;
    margin: 25px 0;
}

.detail-box {
    height: 100%;
    padding: 20px;
    border: 1px solid #e5ddff;
    border-radius: 14px;
    background: #faf8ff;
}

.detail-label {
    margin-bottom: 8px;
    color: var(--muted);
    font-size: 13px;
}

.detail-value {
    font-size: 22px;
    font-weight: 800;
    overflow-wrap: anywhere;
}

.amount-box {
    margin-top: 22px;
    padding: 26px;
    border-radius: 16px;
    text-align: center;
    color: white;
    background: linear-gradient(115deg, #4824a8, #7443ed);
}

.amount-title {
    font-size: 13px;
    letter-spacing: 1px;
}

.amount {
    margin-top: 8px;
    font-size: 36px;
    font-weight: 900;
}

.invoice-status {
    display: inline-block;
    margin-top: 15px;
    padding: 7px 12px;
    border-radius: 20px;
    color: #176c43;
    background: #dcfce7;
    font-size: 12px;
    font-weight: 700;
}

.invoice-actions {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    flex-wrap: wrap;
    margin-top: 25px;
}

.print-btn {
    padding: 12px 18px;
    border: none;
    border-radius: 10px;
    color: white;
    background: #198754;
    font-weight: 700;
}

.footer {
    margin-top: 25px;
    text-align: center;
    color: #8a90a5;
    font-size: 12px;
}

@media(max-width: 600px) {
    .top-header { padding: 16px 20px; }
    .header-tag { display: none; }
    .main-container { margin-top: 25px; }
    .page-heading h1 { font-size: 25px; }
    .search-content, .invoice-content { padding: 22px 18px; }
    .amount { font-size: 29px; }
}

@media print {
    body { background: white; }
    .top-header, .search-card, .page-heading,
    .breadcrumb-line, .footer, .invoice-actions {
        display: none !important;
    }
    .main-container { margin: 0; max-width: 100%; padding: 0; }
    #invoiceDetails { display: block !important; margin: 0; }
    .invoice-card { box-shadow: none; border: none; }
    .amount-box { print-color-adjust: exact; -webkit-print-color-adjust: exact; }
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
        &nbsp; / &nbsp; Finance &nbsp; / &nbsp; <strong>View Invoice</strong>
    </div>

    <div class="page-heading">
        <div>
            <h1>View Invoice</h1>
            <p>Search and review your invoice details.</p>
        </div>
        <div class="heading-badge">
            <i class="bi bi-file-earmark-text me-2"></i>Invoice Lookup
        </div>
    </div>

    <section class="search-card">
        <div class="card-accent"></div>
        <div class="search-content">

            <div class="section-heading">
                <div class="section-icon"><i class="bi bi-search"></i></div>
                <div>
                    <h3>Find Invoice</h3>
                    <p>Enter the invoice ID to retrieve the saved details.</p>
                </div>
            </div>

            <form id="searchForm" onsubmit="viewInvoice(event)">
                <div class="row align-items-end g-3">
                    <div class="col-md-8">
                        <label for="invoiceId" class="form-label">
                            Invoice ID <span class="text-danger">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">
                                <i class="bi bi-hash"></i>
                            </span>
                            <input type="number" id="invoiceId"
                                   class="form-control"
                                   placeholder="Enter invoice ID"
                                   min="1" step="1" required>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <button type="submit" class="view-btn" id="viewBtn">
                            <i class="bi bi-eye me-2"></i>View Invoice
                        </button>
                    </div>
                </div>

                <div class="actions">
                    <a href="javascript:history.back()" class="back-btn">
                        <i class="bi bi-arrow-left"></i> Back
                    </a>
                    <button type="reset" class="reset-btn" id="resetBtn">
                        <i class="bi bi-arrow-counterclockwise"></i> Reset
                    </button>
                </div>
            </form>

            <div id="message" class="mt-3" role="status" aria-live="polite"></div>
        </div>
    </section>

    <section id="invoiceDetails" class="invoice-card">
        <div class="card-accent"></div>
        <div class="invoice-content">

            <div class="invoice-heading">
                <div class="invoice-logo">
                    <i class="bi bi-receipt-cutoff"></i>
                </div>
                <h2>INVOICE</h2>
                <p>Smart Tool Room &amp; Production Management System</p>
                <span class="invoice-status">
                    <i class="bi bi-check-circle-fill me-1"></i>Invoice Record Retrieved
                </span>
            </div>

            <div class="invoice-line"></div>

            <div class="row g-3">
                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">
                            <i class="bi bi-file-earmark-text me-2"></i>Invoice ID
                        </div>
                        <div class="detail-value" id="displayInvoiceId">—</div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">
                            <i class="bi bi-briefcase me-2"></i>Job ID
                        </div>
                        <div class="detail-value" id="displayJobId">—</div>
                    </div>
                </div>
            </div>

            <div class="amount-box">
                <div class="amount-title">TOTAL INVOICE AMOUNT</div>
                <div class="amount">
                    ₹ <span id="displayAmount">0.00</span>
                </div>
            </div>

            <div class="invoice-actions">
                <button type="button" class="reset-btn" onclick="resetPage()">
                    <i class="bi bi-search"></i> Search Another
                </button>
                <button type="button" class="print-btn" onclick="window.print()">
                    <i class="bi bi-printer me-2"></i>Print Invoice
                </button>
            </div>
        </div>
    </section>

    <div class="footer">
        © Smart Tool Room &amp; Production Management System
    </div>
</main>

<script>
function showMessage(type, message) {
    var box = document.getElementById("message");
    var icon = type === "success"
        ? "bi-check-circle-fill"
        : type === "warning"
            ? "bi-exclamation-triangle-fill"
            : "bi-x-circle-fill";

    box.innerHTML =
        '<div class="alert alert-' + type + ' mb-0">' +
        '<i class="bi ' + icon + ' me-2"></i>' +
        message + '</div>';
}

async function viewInvoice(event) {
    event.preventDefault();

    var invoiceInput = document.getElementById("invoiceId");
    var invoiceId = Number(invoiceInput.value);
    var viewBtn = document.getElementById("viewBtn");
    var details = document.getElementById("invoiceDetails");

    if (!Number.isInteger(invoiceId) || invoiceId <= 0) {
        showMessage("warning", "Please enter a valid positive Invoice ID.");
        invoiceInput.focus();
        return;
    }

    details.style.display = "none";
    document.getElementById("message").innerHTML = "";

    viewBtn.disabled = true;
    viewBtn.innerHTML =
        '<span class="spinner-border spinner-border-sm me-2"></span>Searching...';

    try {
        var response = await fetch(
            "http://localhost:8082/invoice/" + encodeURIComponent(invoiceId)
        );

        if (!response.ok) {
            throw new Error(response.status === 404
                ? "Invoice not found. Please check the Invoice ID."
                : "Unable to retrieve invoice. HTTP " + response.status);
        }

        var data = await response.json();

        if (data.invoiceId == null || data.jobId == null || data.amount == null) {
            throw new Error("The response does not contain all expected invoice fields.");
        }

        document.getElementById("displayInvoiceId").textContent = data.invoiceId;
        document.getElementById("displayJobId").textContent = data.jobId;

        var amount = Number(data.amount);
        if (!Number.isFinite(amount)) {
            throw new Error("The invoice amount returned by the server is invalid.");
        }

        document.getElementById("displayAmount").textContent =
            amount.toLocaleString("en-IN", {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            });

        details.style.display = "block";
        showMessage("success", "Invoice retrieved successfully.");

        details.scrollIntoView({ behavior: "smooth", block: "start" });

    } catch (error) {
        console.error("View Invoice Error:", error);
        details.style.display = "none";
        showMessage("danger", error.message || "Failed to load invoice.");
    } finally {
        viewBtn.disabled = false;
        viewBtn.innerHTML = '<i class="bi bi-eye me-2"></i>View Invoice';
    }
}

function resetPage() {
    document.getElementById("searchForm").reset();
    document.getElementById("message").innerHTML = "";
    document.getElementById("invoiceDetails").style.display = "none";
    document.getElementById("invoiceId").focus();
}

document.getElementById("resetBtn").addEventListener("click", function() {
    document.getElementById("message").innerHTML = "";
    document.getElementById("invoiceDetails").style.display = "none";
});
</script>

</body>
</html>
