
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Allocate Material | Smart Tool Room</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet"

href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
:root {
    --purple: #7040f5;
    --purple-dark: #4d25c8;
    --purple-light: #f1edff;
    --navy: #172047;
    --muted: #7b87a6;
    --border: #dfe3f3;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
    min-height: 100vh;
    color: var(--navy);
    background:
        radial-gradient(circle at top left, #eae4ff, transparent 38%),
        linear-gradient(135deg, #f8f8ff, #eff2ff);
}

button, input {
    font-family: inherit;
}

/* Header */
.topbar {
    min-height: 82px;
    padding: 14px 5%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: white;
    background: linear-gradient(105deg, #19153e, #5025c6, #7440f5);
    box-shadow: 0 5px 22px rgba(53, 33, 122, 0.2);
}

.brand {
    display: flex;
    align-items: center;
    gap: 14px;
}

.brand-logo {
    width: 53px;
    height: 53px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 15px;
    color: #ffbd51;
    background: rgba(255,255,255,0.15);
    border: 1px solid rgba(255,255,255,0.2);
    font-size: 26px;
}

.brand h2 {
    font-size: 21px;
    font-weight: 800;
}

.brand p {
    margin-top: 3px;
    color: #e5ddff;
    font-size: 11px;
}

.header-tag {
    padding: 11px 18px;
    border-radius: 30px;
    background: rgba(255,255,255,0.14);
    border: 1px solid rgba(255,255,255,0.2);
    font-size: 12px;
    font-weight: 600;
}

/* Main container */
.container {
    width: 92%;
    max-width: 1500px;
    margin: 28px auto 0;
}

/* Heading and Back/Reset */
.page-heading {
    display: grid;
    grid-template-columns: 1fr auto 1fr;
    align-items: center;
    gap: 18px;
    margin-bottom: 25px;
}

.heading-center {
    text-align: center;
}

.heading-center h1 {
    font-size: clamp(24px, 2.4vw, 34px);
    font-weight: 800;
    letter-spacing: -0.7px;
}

.heading-center p {
    margin-top: 5px;
    color: var(--muted);
    font-size: 12px;
}

.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    border: none;
    border-radius: 12px;
    padding: 12px 19px;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: 0.2s ease;
}

.btn:hover {
    transform: translateY(-2px);
}

.btn-back {
    justify-self: start;
    color: var(--navy);
    background: white;
    border: 1px solid #dcd8f5;
    box-shadow: 0 5px 15px rgba(53, 33, 122, 0.06);
}

.btn-reset {
    justify-self: end;
    min-width: 120px;
    color: white;
    background: linear-gradient(110deg, #8050ff, #5529ce);
    box-shadow: 0 7px 18px rgba(100, 56, 225, 0.2);
}

/* Main card */
.main-card {
    position: relative;
    overflow: hidden;
    padding: 19px;
    background: white;
    border: 1px solid #e6e5f5;
    border-radius: 22px;
    box-shadow: 0 16px 45px rgba(46, 38, 105, 0.08);
}

.main-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 5px;
    background: linear-gradient(90deg, #6430ef, #ac7aff, #ff9e37);
}

.card-layout {
    display: grid;
    grid-template-columns: 0.82fr 1.38fr;
    gap: 28px;
}

/* Information panel */
.info-panel {
    position: relative;
    overflow: hidden;
    padding: 29px;
    border-radius: 17px;
    background: linear-gradient(145deg, #f0ebff, #fbf9ff 72%, #fff4e7);
}

.info-icon {
    width: 75px;
    height: 75px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 20px;
    border-radius: 22px;
    color: white;
    background: linear-gradient(135deg, #8854ff, #4b20c4);
    box-shadow: 0 10px 22px rgba(98, 51, 219, 0.22);
    font-size: 29px;
}

.info-panel h2 {
    margin-bottom: 11px;
    font-size: 22px;
    font-weight: 800;
}

.info-panel > p {
    color: #6c7aa0;
    font-size: 12px;
    line-height: 1.9;
}

.workflow-tag {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    margin: 21px 0;
    padding: 11px 14px;
    border-radius: 10px;
    color: #a96300;
    background: #fff0d8;
    font-size: 10px;
    font-weight: 800;
}

.features {
    list-style: none;
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.features li {
    display: flex;
    align-items: center;
    gap: 10px;
    color: #52618a;
    font-size: 11px;
}

.features i {
    color: var(--purple);
    font-size: 15px;
}

.decor-icon {
    position: absolute;
    right: 19px;
    bottom: 17px;
    color: rgba(112, 64, 245, 0.08);
    font-size: 83px;
}

/* Form */
.form-panel {
    padding: 13px 5px 8px 0;
}

.form-title {
    display: flex;
    align-items: center;
    gap: 14px;
    padding-bottom: 18px;
    margin-bottom: 20px;
    border-bottom: 1px solid var(--border);
}

.form-title-icon {
    width: 54px;
    height: 54px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--purple);
    background: var(--purple-light);
    border-radius: 16px;
    font-size: 22px;
}

.form-title h2 {
    font-size: 19px;
    font-weight: 800;
}

.form-title p {
    margin-top: 4px;
    color: var(--muted);
    font-size: 10px;
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    font-size: 12px;
    font-weight: 700;
}

.required {
    color: #e84747;
}

.input-wrap {
    display: flex;
    align-items: center;
    padding: 0 15px;
    border: 1px solid #dbe0f1;
    border-radius: 12px;
    background: #fcfcff;
    transition: 0.2s;
}

.input-wrap:focus-within {
    border-color: var(--purple);
    background: white;
    box-shadow: 0 0 0 4px rgba(112,64,245,0.09);
}

.input-wrap i {
    width: 25px;
    color: #897bb9;
    font-size: 14px;
}

.input-wrap input {
    width: 100%;
    height: 51px;
    border: none;
    outline: none;
    background: transparent;
    color: var(--navy);
    font-size: 12px;
}

.input-wrap input::placeholder {
    color: #9aa5c0;
}

.help-text {
    margin-top: 6px;
    color: #8792af;
    font-size: 10px;
}

.btn-allocate {
    width: 100%;
    min-height: 55px;
    margin-top: 3px;
    color: white;
    background: linear-gradient(100deg, #7946fa, #5026c7);
    border-radius: 12px;
    box-shadow: 0 8px 19px rgba(92,44,211,0.2);
    font-size: 12px;
}

/* Links below the form */
.form-actions {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    margin-top: 18px;
}

.text-link {
    color: var(--purple);
    text-decoration: none;
    font-size: 11px;
    font-weight: 700;
}

.text-link:hover {
    text-decoration: underline;
}

/* Quick navigation */
.quick-links {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 17px;
    margin-top: 19px;
}

.quick-card {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 17px;
    color: var(--navy);
    background: white;
    border: 1px solid #e8e7f7;
    border-radius: 16px;
    text-decoration: none;
    box-shadow: 0 7px 22px rgba(46,38,105,0.04);
    transition: 0.2s;
}

.quick-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 24px rgba(46,38,105,0.09);
}

.quick-icon {
    width: 49px;
    height: 49px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 13px;
    font-size: 20px;
}

.quick-icon.purple {
    color: #7040f5;
    background: #f0eaff;
}

.quick-icon.orange {
    color: #e9800b;
    background: #fff0df;
}

.quick-icon.green {
    color: #18a75b;
    background: #e5f9ed;
}

.quick-content {
    flex: 1;
}

.quick-content h3 {
    margin-bottom: 4px;
    font-size: 12px;
}

.quick-content p {
    color: var(--muted);
    font-size: 9px;
    line-height: 1.6;
}

.quick-arrow {
    width: 30px;
    height: 30px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--purple);
    background: #f0eaff;
    border-radius: 50%;
    font-size: 11px;
}

.footer {
    padding: 21px 10px 15px;
    text-align: center;
    color: #7c89aa;
    font-size: 10px;
}

.footer i {
    margin-right: 5px;
    color: var(--purple);
}

/* Responsive */
@media (max-width: 950px) {
    .container {
        width: 94%;
    }

    .card-layout {
        grid-template-columns: 1fr;
    }

    .quick-links {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 600px) {
    .topbar {
        padding: 13px 4%;
    }

    .brand-logo {
        width: 43px;
        height: 43px;
        font-size: 21px;
    }

    .brand h2 {
        font-size: 16px;
    }

    .brand p {
        font-size: 9px;
    }

    .header-tag {
        display: none;
    }

    .container {
        margin-top: 20px;
    }

    .page-heading {
        grid-template-columns: 1fr 1fr;
        gap: 12px;
    }

    .heading-center {
        grid-column: 1 / -1;
        grid-row: 1;
    }

    .btn-back {
        grid-column: 1;
        grid-row: 2;
    }

    .btn-reset {
        grid-column: 2;
        grid-row: 2;
    }

    .btn {
        padding: 11px 13px;
        font-size: 11px;
    }

    .main-card {
        padding: 12px;
    }

    .info-panel {
        padding: 22px;
    }

    .form-panel {
        padding: 10px 4px;
    }

    .form-title h2 {
        font-size: 16px;
    }

    .form-actions {
        align-items: flex-start;
    }
}
</style>
</head>

<body>

<!-- Header: No sidebar -->
<header class="topbar">
    <div class="brand">
        <div class="brand-logo">
            <i class="fa-solid fa-gears"></i>
        </div>

        <div>
            <h2>Smart Tool Room</h2>
            <p>Production Management System</p>
        </div>
    </div>

    <div class="header-tag">
        <i class="fa-solid fa-boxes-stacked"></i>
        &nbsp; Inventory Management
    </div>
</header>

<main class="container">

    <!-- Page heading -->
    <section class="page-heading">

        <button type="button" class="btn btn-back" onclick="goBack()">
            <i class="fa-solid fa-arrow-left"></i>
            Back
        </button>

        <div class="heading-center">
            <h1>Allocate Material</h1>
            <p>Assign material stock to a production job and record consumption.</p>
        </div>

        <button type="button" class="btn btn-reset" onclick="resetForm()">
            <i class="fa-solid fa-rotate-right"></i>
            Reset
        </button>

    </section>

    <!-- Allocation card -->
    <section class="main-card">

        <div class="card-layout">

            <div class="info-panel">

                <div class="info-icon">
                    <i class="fa-solid fa-boxes-stacked"></i>
                </div>

                <h2>Material Allocation</h2>

                <p>
                    Allocate the required quantity of material to a production
                    job while maintaining accurate stock and material
                    consumption records.
                </p>

                <div class="workflow-tag">
                    <i class="fa-solid fa-shield-halved"></i>
                    INVENTORY WORKFLOW
                </div>

                <ul class="features">
                    <li><i class="fa-solid fa-circle-check"></i>
                        Link material to a job order</li>
                    <li><i class="fa-solid fa-circle-check"></i>
                        Record quantity consumed</li>
                    <li><i class="fa-solid fa-circle-check"></i>
                        Maintain stock information</li>
                    <li><i class="fa-solid fa-circle-check"></i>
                        Track material consumption</li>
                </ul>

                <i class="fa-solid fa-cubes decor-icon"></i>
            </div>

            <!-- Form -->
            <div class="form-panel">

                <div class="form-title">
                    <div class="form-title-icon">
                        <i class="fa-solid fa-clipboard-check"></i>
                    </div>

                    <div>
                        <h2>Allocation Details</h2>
                        <p>Enter the job, material and quantity information.</p>
                    </div>
                </div>

                <form id="allocationForm" onsubmit="submitAllocation(event)">

                    <div class="form-group">
                        <label for="jobId">
                            Job ID <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-briefcase"></i>
                            <input type="number"
                                   id="jobId"
                                   name="jobId"
                                   placeholder="Enter job order ID"
                                   min="1" step="1" required>
                        </div>

                        <p class="help-text">
                            Enter the existing job order ID.
                        </p>
                    </div>

                    <div class="form-group">
                        <label for="allocateMaterialId">
                            Material ID <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-cubes-stacked"></i>
                            <input type="number"
                                   id="allocateMaterialId"
                                   name="materialId"
                                   placeholder="Enter material ID"
                                   min="1" step="1" required>
                        </div>

                        <p class="help-text">
                            Use the Material ID from the View Materials page.
                        </p>
                    </div>

                    <div class="form-group">
                        <label for="quantityUsed">
                            Quantity to Allocate
                            <span class="required">*</span>
                        </label>

                        <div class="input-wrap">
                            <i class="fa-solid fa-cube"></i>
                            <input type="number"
                                   id="quantityUsed"
                                   name="quantityUsed"
                                   placeholder="Enter quantity"
                                   min="1" step="1" required>
                        </div>

                        <p class="help-text">
                            Enter a positive whole number within available stock.
                        </p>
                    </div>

                    <button type="submit" class="btn btn-allocate">
                        <i class="fa-solid fa-link"></i>
                        Allocate Material
                    </button>

                </form>

                <div class="form-actions">
                    <a class="text-link" href="MaterialList.jsp">
                        <i class="fa-solid fa-arrow-left"></i>
                        Back to Materials
                    </a>

                    <a class="text-link" href="MaterialConsumption.jsp">
                        View Consumption
                        <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>

            </div>
        </div>
    </section>

    <!-- Quick links -->
    <section class="quick-links">

        <a class="quick-card" href="MaterialList.jsp">
            <div class="quick-icon purple">
                <i class="fa-solid fa-list"></i>
            </div>

            <div class="quick-content">
                <h3>View Materials</h3>
                <p>Check stock levels and material information.</p>
            </div>

            <div class="quick-arrow">
                <i class="fa-solid fa-chevron-right"></i>
            </div>
        </a>

        <a class="quick-card" href="MaterialConsumption.jsp">
            <div class="quick-icon orange">
                <i class="fa-solid fa-chart-column"></i>
            </div>

            <div class="quick-content">
                <h3>Material Consumption</h3>
                <p>View materials used in production jobs.</p>
            </div>

            <div class="quick-arrow">
                <i class="fa-solid fa-chevron-right"></i>
            </div>
        </a>

        <a class="quick-card" href="AddMaterial.jsp">
            <div class="quick-icon green">
                <i class="fa-solid fa-plus"></i>
            </div>

            <div class="quick-content">
                <h3>Add Material</h3>
                <p>Add new materials to inventory.</p>
            </div>

            <div class="quick-arrow">
                <i class="fa-solid fa-chevron-right"></i>
            </div>
        </a>

    </section>

    <footer class="footer">
        <i class="fa-solid fa-gears"></i>
        Smart Tool Room &amp; Production Management System
    </footer>

</main>

<!-- Keep the existing JavaScript -->
<script src="js/Material.js"></script>

<script>
function goBack() {
    if (window.history.length > 1) {
        window.history.back();
    } else {
        window.location.href = "MaterialList.jsp";
    }
}

function resetForm() {
    document.getElementById("allocationForm").reset();
}

function submitAllocation(event) {
    event.preventDefault();

    var jobId = document.getElementById("jobId").value.trim();
    var materialId = document.getElementById("allocateMaterialId").value.trim();
    var quantityUsed = document.getElementById("quantityUsed").value.trim();

    if (jobId === "" || materialId === "" || quantityUsed === "") {
        alert("Please fill in all required fields.");
        return;
    }

    if (!Number.isInteger(Number(jobId)) || Number(jobId) <= 0) {
        alert("Please enter a valid Job ID.");
        return;
    }

    if (!Number.isInteger(Number(materialId)) || Number(materialId) <= 0) {
        alert("Please enter a valid Material ID.");
        return;
    }

    if (!Number.isInteger(Number(quantityUsed)) ||
        Number(quantityUsed) <= 0) {
        alert("Quantity must be a positive whole number.");
        return;
    }

    if (typeof window.allocateMaterial !== "function") {
        alert("Material.js did not load. Please check the script path.");
        return;
    }

    /* Calls the existing function from Material.js */
    window.allocateMaterial();
}
</script>

</body>
</html>

