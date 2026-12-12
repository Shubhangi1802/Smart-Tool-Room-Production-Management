
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Material | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        :root {
            --navy: #21103f;
            --purple: #6d28d9;
            --violet: #9333ea;
            --text: #302044;
            --muted: #88799b;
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
                radial-gradient(circle at 5% 5%, rgba(147,51,234,.13), transparent 32%),
                radial-gradient(circle at 95% 90%, rgba(109,40,217,.13), transparent 34%),
                #f7f5fc;
        }

        /* Top header */
        .top-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            padding: 17px clamp(18px, 4vw, 55px);
            color: white;
            background: linear-gradient(115deg, #21103f, #4c1d95 65%, #7e22ce);
            box-shadow: 0 8px 25px rgba(48,20,83,.17);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .brand-icon {
            width: 49px;
            height: 49px;
            display: grid;
            place-items: center;
            border-radius: 15px;
            color: #ffd166;
            font-size: 22px;
            background: rgba(255,255,255,.13);
            border: 1px solid rgba(255,255,255,.22);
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

        .header-badge {
            padding: 10px 15px;
            border: 1px solid rgba(255,255,255,.2);
            border-radius: 30px;
            background: rgba(255,255,255,.12);
            font-size: 12px;
            white-space: nowrap;
        }

        /* Main content */
        .main-container {
            width: 94%;
            max-width: 1050px;
            margin: 36px auto 45px;
        }

        .breadcrumb-line {
            margin-bottom: 23px;
            color: var(--muted);
            font-size: 13px;
        }

        .breadcrumb-line a {
            color: var(--muted);
            text-decoration: none;
        }

        .breadcrumb-line a:hover {
            color: var(--purple);
        }

        .breadcrumb-line i {
            margin-right: 6px;
            color: var(--purple);
        }

        .page-heading {
            margin-bottom: 25px;
        }

        .page-heading h2 {
            margin: 0 0 8px;
            color: var(--navy);
            font-size: clamp(27px, 3vw, 34px);
            font-weight: 850;
        }

        .page-heading p {
            margin: 0;
            color: var(--muted);
            font-size: 14px;
        }

        /* Card */
        .update-card {
            overflow: hidden;
            background: white;
            border: 1px solid #e9e0f5;
            border-radius: 23px;
            box-shadow: 0 22px 60px rgba(48,20,83,.12);
        }

        .card-topline {
            height: 5px;
            background: linear-gradient(90deg, #6d28d9, #c084fc, #f0abfc);
        }

        .card-content {
            padding: clamp(22px, 4vw, 38px);
        }

        /* Decorative left panel */
        .info-panel {
            height: 100%;
            padding: 30px;
            border: 1px solid #e8dcfb;
            border-radius: 18px;
            background: linear-gradient(150deg, #f0e8ff, #faf7ff 75%, #fff5fb);
        }

        .info-icon {
            width: 62px;
            height: 62px;
            display: grid;
            place-items: center;
            margin-bottom: 22px;
            border-radius: 19px;
            color: white;
            font-size: 25px;
            background: linear-gradient(135deg, #8b5cf6, #5b21b6);
            box-shadow: 0 10px 23px rgba(109,40,217,.24);
        }

        .info-panel h3 {
            margin-bottom: 12px;
            color: var(--navy);
            font-size: 22px;
            font-weight: 850;
        }

        .info-panel > p {
            color: #746487;
            font-size: 14px;
            line-height: 1.8;
        }

        .info-list {
            padding: 0;
            margin: 24px 0 0;
            list-style: none;
        }

        .info-list li {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 17px 0;
            color: #55446b;
            font-size: 13px;
        }

        .info-list i {
            color: var(--purple);
        }

        .tip-box {
            margin-top: 27px;
            padding: 14px;
            border: 1px solid #e8dcfb;
            border-radius: 13px;
            background: rgba(255,255,255,.8);
            color: #746487;
            font-size: 12px;
            line-height: 1.7;
        }

        .tip-box i {
            margin-right: 5px;
            color: #e49a24;
        }

        /* Form */
        .form-panel {
            padding: 5px 3px;
        }

        .form-title {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 28px;
        }

        .form-title-icon {
            width: 47px;
            height: 47px;
            display: grid;
            place-items: center;
            border-radius: 14px;
            background: #f2eaff;
            color: var(--purple);
            font-size: 19px;
        }

        .form-title h3 {
            margin: 0;
            color: var(--navy);
            font-size: 21px;
            font-weight: 850;
        }

        .form-title p {
            margin: 5px 0 0;
            color: var(--muted);
            font-size: 12px;
        }

        .form-label {
            display: block;
            margin-bottom: 10px;
            color: #453456;
            font-size: 13px;
            font-weight: 750;
        }

        .required {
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
            font-size: 15px;
            pointer-events: none;
        }

        .form-control {
            min-height: 52px;
            width: 100%;
            padding: 12px 15px 12px 43px;
            border: 1px solid #dfd3ef;
            border-radius: 12px;
            background: #fff;
            color: var(--text);
            font-size: 14px;
            box-shadow: none;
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
            margin-top: 8px;
            color: #9689a7;
            font-size: 11px;
        }

        /* Buttons */
        .button-area {
            display: flex;
            gap: 12px;
            margin-top: 27px;
        }

        .update-btn,
        .cancel-btn {
            min-height: 50px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 9px;
            padding: 12px 18px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 800;
            text-decoration: none;
            cursor: pointer;
            transition: transform .2s, box-shadow .2s, background .2s;
        }

        .update-btn {
            flex: 1;
            border: 0;
            color: white;
            background: linear-gradient(110deg, #6d28d9, #9333ea);
            box-shadow: 0 8px 20px rgba(109,40,217,.23);
        }

        .update-btn:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 12px 25px rgba(109,40,217,.3);
        }

        .cancel-btn {
            flex: 1;
            border: 1px solid #e4d8f5;
            color: #5b21b6;
            background: #f5f0ff;
        }

        .cancel-btn:hover {
            color: #4c1d95;
            background: #eae0ff;
            transform: translateY(-2px);
        }

        .form-note {
            margin-top: 19px;
            color: #9689a7;
            font-size: 11px;
            text-align: center;
        }

        .form-note i {
            color: var(--purple);
            margin-right: 5px;
        }

        .page-footer {
            margin-top: 23px;
            color: #9689a7;
            font-size: 11px;
            text-align: center;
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

            .header-badge {
                display: none;
            }

            .main-container {
                margin-top: 24px;
            }

            .card-content {
                padding: 18px;
            }

            .info-panel {
                padding: 23px;
            }

            .form-panel {
                padding: 8px 2px;
            }

            .button-area {
                flex-direction: column;
            }

            .update-btn,
            .cancel-btn {
                width: 100%;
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

    <div class="header-badge">
        <i class="fa-solid fa-boxes-stacked me-2"></i>
        Inventory Management
    </div>
</header>

<main class="main-container">

    <div class="breadcrumb-line">
        <i class="fa-solid fa-house"></i>
        <a href="AdminDashboard.jsp">Home</a>
        <span class="mx-2">/</span>
        <a href="MaterialList.jsp">Materials</a>
        <span class="mx-2">/</span>
        Update Material
    </div>

    <div class="page-heading">
        <h2>Update Material</h2>
        <p>Keep your inventory information accurate and up to date.</p>
    </div>

    <section class="update-card">
        <div class="card-topline"></div>

        <div class="card-content">
            <div class="row g-4 g-xl-5 align-items-stretch">

                <!-- Information panel -->
                <div class="col-lg-5">
                    <aside class="info-panel">

                        <div class="info-icon">
                            <i class="fa-solid fa-box-open"></i>
                        </div>

                        <h3>Inventory Management</h3>

                        <p>
                            Update material details to keep your stock
                            records reliable for production planning.
                        </p>

                        <ul class="info-list">
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Maintain correct material names</span>
                            </li>
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Keep available stock updated</span>
                            </li>
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Support production requirements</span>
                            </li>
                            <li>
                                <i class="fa-solid fa-circle-check"></i>
                                <span>Reduce inventory entry errors</span>
                            </li>
                        </ul>

                        <div class="tip-box">
                            <i class="fa-solid fa-lightbulb"></i>
                            <strong>Tip:</strong>
                            Verify the material name and quantity before
                            saving your changes.
                        </div>

                    </aside>
                </div>

                <!-- Update form -->
                <div class="col-lg-7">
                    <div class="form-panel">

                        <div class="form-title">
                            <div class="form-title-icon">
                                <i class="fa-solid fa-pen-to-square"></i>
                            </div>
                            <div>
                                <h3>Material Details</h3>
                                <p>Modify the fields below and save your changes.</p>
                            </div>
                        </div>

                        <input type="hidden" id="materialId">

                        <div class="mb-4">
                            <label for="updateMaterialName" class="form-label">
                                Material Name
                                <span class="required">*</span>
                            </label>

                            <div class="input-wrap">
                                <i class="fa-solid fa-cubes-stacked"></i>
                                <input
                                    type="text"
                                    id="updateMaterialName"
                                    class="form-control"
                                    placeholder="Enter material name"
                                    maxlength="100"
                                    autocomplete="off"
                                    required>
                            </div>

                            <div class="field-hint">
                                Enter the correct name of the production material.
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="updateQuantity" class="form-label">
                                Available Quantity
                                <span class="required">*</span>
                            </label>

                            <div class="input-wrap">
                                <i class="fa-solid fa-boxes-stacked"></i>
                                <input
                                    type="number"
                                    id="updateQuantity"
                                    class="form-control"
                                    min="1"
                                    step="1"
                                    placeholder="Enter available quantity"
                                    required>
                            </div>

                            <div class="field-hint">
                                Enter a whole number greater than zero.
                            </div>
                        </div>

                        <div class="button-area">
                            <button type="button"
                                    class="update-btn"
                                    onclick="updateMaterial()">
                                <i class="fa-solid fa-floppy-disk"></i>
                                Update Material
                            </button>

                            <a href="MaterialList.jsp" class="cancel-btn">
                                <i class="fa-solid fa-arrow-left"></i>
                                Back to Materials
                            </a>
                        </div>

                        <div class="form-note">
                            <i class="fa-solid fa-shield-halved"></i>
                            Please review all details before updating.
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

<!-- Existing JavaScript: keep the original function -->
<script src="js/Material.js"></script>

<script>
    const params = new URLSearchParams(window.location.search);
    const materialId = params.get("id");

    document.getElementById("materialId").value = materialId || "";
</script>

</body>
</html>
