<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Material | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        :root {
            --navy: #21103f;
            --purple: #6d28d9;
            --violet: #9333ea;
            --purple-soft: #f3edff;
            --text: #2d2042;
            --muted: #857796;
            --border: #e7def3;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: "Segoe UI", Arial, sans-serif;
            color: var(--text);
            background:
                radial-gradient(circle at 5% 5%, rgba(147,51,234,.12), transparent 30%),
                radial-gradient(circle at 95% 90%, rgba(109,40,217,.12), transparent 30%),
                #f7f5fc;
        }

        /* Header */
        .top-header {
            background: linear-gradient(115deg, #21103f, #4c1d95 65%, #7e22ce);
            color: white;
            padding: 17px clamp(18px, 4vw, 55px);
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 18px;
            box-shadow: 0 8px 25px rgba(48,20,83,.18);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .brand-icon {
            width: 49px;
            height: 49px;
            border-radius: 15px;
            display: grid;
            place-items: center;
            font-size: 22px;
            background: rgba(255,255,255,.13);
            border: 1px solid rgba(255,255,255,.2);
            color: #ffd166;
        }

        .brand h1 {
            margin: 0;
            font-size: 22px;
            font-weight: 800;
        }

        .brand p {
            margin: 4px 0 0;
            font-size: 12px;
            color: #e9ddff;
        }

        .header-tag {
            padding: 10px 15px;
            border-radius: 30px;
            font-size: 12px;
            color: white;
            background: rgba(255,255,255,.12);
            border: 1px solid rgba(255,255,255,.22);
        }

        /* Main layout */
        .main-container {
            width: 94%;
            max-width: 1120px;
            margin: 35px auto 45px;
        }

        .breadcrumb-line {
            color: var(--muted);
            font-size: 13px;
            margin-bottom: 18px;
        }

        .breadcrumb-line i {
            color: var(--purple);
            margin-right: 7px;
        }

        .breadcrumb-line a {
            color: var(--muted);
            text-decoration: none;
        }

        .breadcrumb-line a:hover {
            color: var(--purple);
        }

        .page-intro {
            display: flex;
            justify-content: space-between;
            align-items: end;
            gap: 18px;
            flex-wrap: wrap;
            margin-bottom: 25px;
        }

        .page-intro h2 {
            margin: 0 0 7px;
            font-size: clamp(26px, 3vw, 34px);
            font-weight: 850;
            color: var(--navy);
        }

        .page-intro p {
            margin: 0;
            color: var(--muted);
            font-size: 14px;
        }

        .secure-note {
            color: #6d28d9;
            font-size: 12px;
        }

        /* Main card */
        .material-card {
            background: white;
            border: 1px solid #e9e0f5;
            border-radius: 23px;
            overflow: hidden;
            box-shadow: 0 22px 60px rgba(48,20,83,.11);
        }

        .card-topline {
            height: 5px;
            background: linear-gradient(90deg, #6d28d9, #c084fc, #f0abfc);
        }

        .card-content {
            padding: clamp(20px, 3.5vw, 36px);
        }

        /* Information panel */
        .info-panel {
            height: 100%;
            padding: 30px;
            border-radius: 18px;
            background: linear-gradient(150deg, #f0e8ff, #faf7ff 72%, #fff5fb);
            border: 1px solid #e8dcfb;
        }

        .info-icon {
            width: 62px;
            height: 62px;
            display: grid;
            place-items: center;
            border-radius: 19px;
            font-size: 25px;
            color: white;
            background: linear-gradient(135deg, #8b5cf6, #5b21b6);
            box-shadow: 0 10px 23px rgba(109,40,217,.25);
            margin-bottom: 23px;
        }

        .info-panel h3 {
            font-size: 22px;
            font-weight: 850;
            color: var(--navy);
            margin-bottom: 11px;
        }

        .lead-copy {
            color: #746487;
            line-height: 1.8;
            font-size: 14px;
        }

        .feature-list {
            list-style: none;
            padding: 0;
            margin: 25px 0 0;
        }

        .feature-list li {
            display: flex;
            align-items: center;
            gap: 11px;
            margin: 17px 0;
            color: #55446b;
            font-size: 13px;
        }

        .feature-list i {
            color: #7c3aed;
        }

        .stock-tip {
            margin-top: 28px;
            padding: 14px;
            border-radius: 13px;
            background: rgba(255,255,255,.8);
            border: 1px solid #e8dcfb;
            color: #746487;
            font-size: 12px;
            line-height: 1.7;
        }

        .stock-tip i {
            color: #e49a24;
            margin-right: 6px;
        }

        /* Form panel */
        .form-panel {
            padding: 5px 3px 0;
        }

        .form-heading {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 27px;
        }

        .form-heading-icon {
            width: 46px;
            height: 46px;
            display: grid;
            place-items: center;
            color: #7c3aed;
            background: var(--purple-soft);
            border-radius: 14px;
            font-size: 19px;
        }

        .form-heading h3 {
            margin: 0;
            font-size: 21px;
            font-weight: 850;
            color: var(--navy);
        }

        .form-heading p {
            margin: 5px 0 0;
            color: var(--muted);
            font-size: 12px;
        }

        .form-label {
            display: block;
            color: #453456;
            font-size: 13px;
            font-weight: 750;
            margin-bottom: 10px;
        }

        .label-required {
            color: #e05252;
        }

        .input-wrap {
            position: relative;
        }

        .input-wrap > i {
            position: absolute;
            top: 50%;
            left: 15px;
            transform: translateY(-50%);
            color: #9679bd;
            font-size: 14px;
            pointer-events: none;
        }

        .form-control {
            width: 100%;
            min-height: 52px;
            border-radius: 12px;
            border: 1px solid #dfd3ef;
            padding: 12px 15px 12px 43px;
            color: var(--text);
            font-size: 14px;
            background: #fff;
            transition: border-color .2s, box-shadow .2s;
        }

        .form-control::placeholder {
            color: #a69ab6;
        }

        .form-control:hover {
            border-color: #bda4e8;
        }

        .form-control:focus {
            border-color: #8b5cf6;
            box-shadow: 0 0 0 4px rgba(139,92,246,.13);
        }

        .field-hint {
            color: #9689a7;
            font-size: 11px;
            margin-top: 8px;
        }

        /* Submit button */
        .add-btn {
            width: 100%;
            min-height: 53px;
            display: inline-flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 8px;
            border: 0;
            border-radius: 12px;
            color: white;
            font-size: 14px;
            font-weight: 800;
            background: linear-gradient(110deg, #6d28d9, #9333ea);
            box-shadow: 0 9px 22px rgba(109,40,217,.22);
            transition: transform .2s, box-shadow .2s;
        }

        .add-btn:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 13px 27px rgba(109,40,217,.3);
        }

        .form-actions {
            margin-top: 19px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
            color: #705a87;
            font-size: 13px;
            font-weight: 750;
            padding: 9px 0;
        }

        .back-btn:hover {
            color: #6d28d9;
        }

        .form-footnote {
            color: #9689a7;
            font-size: 11px;
        }

        /* Quick action cards */
        .quick-actions {
            margin-top: 30px;
            padding-top: 25px;
            border-top: 1px solid var(--border);
        }

        .quick-actions-heading {
            margin-bottom: 16px;
        }

        .quick-actions-heading h4 {
            margin: 0 0 6px;
            color: var(--navy);
            font-size: 17px;
            font-weight: 850;
        }

        .quick-actions-heading h4 i {
            color: #e49a24;
        }

        .quick-actions-heading p {
            margin: 0;
            color: var(--muted);
            font-size: 12px;
        }

        .quick-action-card {
            height: 100%;
            min-height: 185px;
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            padding: 18px;
            border-radius: 15px;
            text-decoration: none;
            background: white;
            border: 1px solid var(--border);
            box-shadow: 0 5px 16px rgba(48,20,83,.04);
            transition: transform .2s, border-color .2s, box-shadow .2s;
        }

        .quick-action-card:hover {
            transform: translateY(-4px);
            border-color: #c4a8f6;
            box-shadow: 0 12px 25px rgba(48,20,83,.10);
        }

        .quick-action-icon {
            width: 41px;
            height: 41px;
            display: grid;
            place-items: center;
            border-radius: 13px;
            margin-bottom: 14px;
            font-size: 17px;
        }

        .quick-action-icon.blue {
            color: #6d28d9;
            background: #f0e8ff;
        }

        .quick-action-icon.orange {
            color: #a96000;
            background: #fff2dd;
        }

        .quick-action-icon.green {
            color: #16845d;
            background: #e6f8f0;
        }

        .quick-action-title {
            color: var(--navy);
            font-size: 13px;
            font-weight: 850;
            margin-bottom: 7px;
        }

        .quick-action-description {
            color: var(--muted);
            font-size: 11px;
            line-height: 1.6;
        }

        .quick-action-link {
            margin-top: auto;
            padding-top: 13px;
            color: #7c3aed;
            font-size: 11px;
            font-weight: 850;
        }

        .page-footer {
            text-align: center;
            margin-top: 23px;
            color: #9689a7;
            font-size: 11px;
        }

        @media (max-width: 991px) {
            .info-panel {
                margin-bottom: 10px;
            }
        }

        @media (max-width: 600px) {
            .top-header {
                align-items: flex-start;
            }

            .header-tag {
                display: none;
            }

            .main-container {
                width: 94%;
                margin-top: 24px;
            }

            .card-content {
                padding: 17px;
            }

            .info-panel {
                padding: 23px;
            }

            .form-panel {
                padding: 8px 2px 0;
            }
        }
    </style>
</head>

<body>

<header class="top-header">
    <div class="brand">
        <div class="brand-icon">
            <i class="fa-solid fa-gears"></i>
        </div>
        <div>
            <h1>Smart Tool Room</h1>
            <p>Production Management System</p>
        </div>
    </div>

    <div class="header-tag">
        <i class="fa-solid fa-boxes-stacked me-2"></i>
        Inventory &amp; Materials
    </div>
</header>

<main class="main-container">

    <div class="breadcrumb-line">
        <i class="fa-solid fa-house"></i>
        <a href="AdminDashboard.jsp">Home</a>
        <span class="mx-2">/</span>
        Inventory
        <span class="mx-2">/</span>
        Add Material
    </div>

    <div class="page-intro">
        <div>
            <h2>Add Material</h2>
            <p>Register production materials and keep stock quantities accurate.</p>
        </div>

        <div class="secure-note">
            <i class="fa-solid fa-circle-check me-1"></i>
            Inventory record entry
        </div>
    </div>

    <section class="material-card">
        <div class="card-topline"></div>

        <div class="card-content">
            <div class="row g-4 g-xl-5 align-items-stretch">

                <!-- Left information panel -->
                <div class="col-lg-5">
                    <aside class="info-panel">

                        <div class="info-icon">
                            <i class="fa-solid fa-box-open"></i>
                        </div>

                        <h3>Material Management</h3>

                        <p class="lead-copy">
                            Keep essential production materials organized
                            and available for the jobs that need them.
                        </p>

                        <ul class="feature-list">
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Maintain accurate stock records</span>
                            </li>
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Track material availability</span>
                            </li>
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Support production planning</span>
                            </li>
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Reduce stock entry mistakes</span>
                            </li>
                        </ul>

                        <div class="stock-tip">
                            <i class="fa-solid fa-lightbulb"></i>
                            <strong>Tip:</strong>
                            Use a clear material name and enter the
                            available quantity carefully.
                        </div>

                    </aside>
                </div>

                <!-- Right form panel -->
                <div class="col-lg-7">
                    <div class="form-panel">

                        <div class="form-heading">
                            <div class="form-heading-icon">
                                <i class="fa-solid fa-clipboard-list"></i>
                            </div>
                            <div>
                                <h3>Material Details</h3>
                                <p>Enter the details below to add a material to inventory.</p>
                            </div>
                        </div>

                        <!-- Existing Material.js function and IDs preserved -->
                        <form id="addMaterialForm"
                              onsubmit="addMaterial(); return false;">

                            <div class="mb-4">
                                <label for="materialName" class="form-label">
                                    Material Name
                                    <span class="label-required">*</span>
                                </label>

                                <div class="input-wrap">
                                    <i class="fa-solid fa-cubes-stacked"></i>
                                    <input
                                        type="text"
                                        id="materialName"
                                        name="materialName"
                                        class="form-control"
                                        placeholder="Example: Steel, Aluminium, Copper"
                                        maxlength="100"
                                        autocomplete="off"
                                        required>
                                </div>

                                <div class="field-hint">
                                    Enter the material name used in production.
                                </div>
                            </div>

                            <div class="mb-4">
                                <label for="quantity" class="form-label">
                                    Available Quantity
                                    <span class="label-required">*</span>
                                </label>

                                <div class="input-wrap">
                                    <i class="fa-solid fa-boxes-stacked"></i>
                                    <input
                                        type="number"
                                        id="quantity"
                                        name="quantity"
                                        class="form-control"
                                        placeholder="Enter available quantity"
                                        min="1"
                                        step="1"
                                        required>
                                </div>

                                <div class="field-hint">
                                    Quantity must be a whole number greater than zero.
                                </div>
                            </div>

                            <button type="submit"
                                    class="add-btn"
                                    id="addMaterialBtn">
                                <i class="fa-solid fa-plus"></i>
                                Add Material
                            </button>

                        </form>

                        <div class="form-actions">
                            <a href="javascript:history.back()" class="back-btn">
                                <i class="fa-solid fa-arrow-left"></i>
                                Back
                            </a>

                            <span class="form-footnote">
                                <i class="fa-solid fa-shield-halved me-1"></i>
                                Check details before submitting
                            </span>
                        </div>

                        <!-- Material navigation -->
                        <div class="quick-actions">

                            <div class="quick-actions-heading">
                                <h4>
                                    <i class="fa-solid fa-bolt me-2"></i>
                                    Material Quick Actions
                                </h4>
                                <p>Manage your inventory from one place.</p>
                            </div>

                            <div class="row g-3">

                                <!-- View Materials -->
                                <div class="col-md-4">
                                    <a class="quick-action-card"
                                       href="MaterialList.jsp">

                                        <span class="quick-action-icon blue">
                                            <i class="fa-solid fa-list-check"></i>
                                        </span>

                                        <span class="quick-action-title">
                                            View Materials
                                        </span>

                                        <span class="quick-action-description">
                                            View, edit and delete stock records.
                                        </span>

                                        <span class="quick-action-link">
                                            Open page
                                            <i class="fa-solid fa-arrow-right ms-1"></i>
                                        </span>
                                    </a>
                                </div>

                                <!-- Allocate Material -->
                                <div class="col-md-4">
                                    <a class="quick-action-card"
                                       href="AllocateMaterial.jsp">

                                        <span class="quick-action-icon orange">
                                            <i class="fa-solid fa-link"></i>
                                        </span>

                                        <span class="quick-action-title">
                                            Allocate Material
                                        </span>

                                        <span class="quick-action-description">
                                            Assign material quantity to a job.
                                        </span>

                                        <span class="quick-action-link">
                                            Open page
                                            <i class="fa-solid fa-arrow-right ms-1"></i>
                                        </span>
                                    </a>
                                </div>

                                <!-- Material Consumption -->
                                <div class="col-md-4">
                                    <a class="quick-action-card"
                                       href="MaterialConsumption.jsp">

                                        <span class="quick-action-icon green">
                                            <i class="fa-solid fa-chart-column"></i>
                                        </span>

                                        <span class="quick-action-title">
                                            Material Consumption
                                        </span>

                                        <span class="quick-action-description">
                                            Review material used for jobs.
                                        </span>

                                        <span class="quick-action-link">
                                            Open page
                                            <i class="fa-solid fa-arrow-right ms-1"></i>
                                        </span>
                                    </a>
                                </div>

                            </div>
                        </div>

                    </div>
                </div>

            </div>
        </div>
    </section>

    <footer class="page-footer">
        Smart Tool Room &amp; Production Management System
    </footer>

</main>

<!-- Keep your existing JavaScript file -->
<script src="js/Material.js"></script>

</body>
</html>
