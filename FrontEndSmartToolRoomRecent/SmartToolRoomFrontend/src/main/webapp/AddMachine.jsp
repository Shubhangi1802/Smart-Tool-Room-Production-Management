
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Machine | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            padding: 30px 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: "Segoe UI", Arial, sans-serif;
            background:
                radial-gradient(circle at 8% 12%, rgba(168,85,247,.18), transparent 32%),
                radial-gradient(circle at 92% 88%, rgba(124,58,237,.17), transparent 35%),
                linear-gradient(135deg, #f9f7ff, #eeebff);
        }

        .machine-card {
            width: 100%;
            max-width: 560px;
            overflow: hidden;
            background: #fff;
            border: 1px solid #e7ddff;
            border-radius: 24px;
            box-shadow: 0 24px 70px rgba(76,29,149,.17);
            transition: transform .25s ease, box-shadow .25s ease;
        }

        .machine-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 30px 80px rgba(76,29,149,.22);
        }

        .top-brand {
            padding: 22px 25px 16px;
            text-align: center;
            background: #fff;
        }

        .brand-icon {
            width: 48px;
            height: 48px;
            margin: 0 auto 9px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 21px;
            border-radius: 15px;
            background: linear-gradient(135deg, #6d28d9, #a855f7);
            box-shadow: 0 7px 18px rgba(124,58,237,.25);
        }

        .top-brand h2 {
            margin: 0;
            color: #251044;
            font-size: 20px;
            font-weight: 800;
            letter-spacing: .5px;
        }

        .top-brand p {
            margin: 4px 0 0;
            color: #8b7aa7;
            font-size: 12px;
        }

        .card-header-custom {
            position: relative;
            overflow: hidden;
            padding: 30px 24px;
            color: #fff;
            text-align: center;
            background: linear-gradient(125deg, #35106e, #6d28d9 58%, #9333ea);
        }

        .card-header-custom::before,
        .card-header-custom::after {
            position: absolute;
            content: "";
            border: 1px solid rgba(255,255,255,.15);
            border-radius: 50%;
            pointer-events: none;
        }

        .card-header-custom::before {
            width: 190px;
            height: 190px;
            top: -125px;
            right: -30px;
        }

        .card-header-custom::after {
            width: 125px;
            height: 125px;
            bottom: -90px;
            left: -25px;
        }

        .header-icon {
            position: relative;
            z-index: 1;
            width: 60px;
            height: 60px;
            margin: 0 auto 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 19px;
            font-size: 25px;
            color: #fff;
            background: rgba(255,255,255,.15);
            border: 1px solid rgba(255,255,255,.28);
        }

        .card-header-custom h1 {
            position: relative;
            z-index: 1;
            margin: 0;
            font-size: 27px;
            font-weight: 800;
        }

        .card-header-custom p {
            position: relative;
            z-index: 1;
            margin: 7px 0 0;
            font-size: 13px;
            color: #e9ddff;
        }

        .card-body-custom {
            padding: 30px 32px 32px;
        }

        .form-label {
            display: block;
            margin-bottom: 9px;
            color: #35105f;
            font-size: 13px;
            font-weight: 700;
        }

        .required {
            color: #ef4444;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper > i {
            position: absolute;
            top: 50%;
            left: 16px;
            z-index: 2;
            color: #7c3aed;
            font-size: 15px;
            transform: translateY(-50%);
            pointer-events: none;
        }

        .form-control,
        .form-select {
            width: 100%;
            height: 49px;
            border: 1px solid #ddd2f7;
            border-radius: 12px;
            background-color: #fbfaff;
            color: #26143f;
            font-size: 14px;
            box-shadow: none;
            transition: border-color .2s ease, box-shadow .2s ease;
        }

        .input-wrapper .form-control,
        .input-wrapper .form-select {
            padding-left: 44px;
        }

        .form-control::placeholder {
            color: #a39ab4;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #8b5cf6;
            background-color: #fff;
            box-shadow: 0 0 0 4px rgba(139,92,246,.13);
        }

        .field-hint {
            margin-top: 7px;
            color: #9588aa;
            font-size: 11px;
        }

        .status-pill {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            margin-top: 13px;
            padding: 7px 11px;
            color: #6d28d9;
            background: #f4edff;
            border: 1px solid #e8dcff;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
        }

        .button-area {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        .btn-add,
        .btn-back {
            flex: 1;
            min-height: 48px;
            border: none;
            border-radius: 12px;
            font-family: inherit;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: transform .2s ease, box-shadow .2s ease;
        }

        .btn-add {
            color: #fff;
            background: linear-gradient(120deg, #7c3aed, #9333ea);
            box-shadow: 0 8px 18px rgba(124,58,237,.23);
        }

        .btn-add:hover {
            color: #fff;
            transform: translateY(-2px);
            box-shadow: 0 12px 24px rgba(124,58,237,.3);
        }

        .btn-back {
            color: #5b21b6;
            background: #f2edff;
            border: 1px solid #e4d8ff;
        }

        .btn-back:hover {
            color: #4c1d95;
            background: #e9ddff;
            transform: translateY(-2px);
        }

        .card-footer-custom {
            padding: 15px 12px;
            color: #87799e;
            background: #faf8ff;
            border-top: 1px solid #eee7fb;
            text-align: center;
            font-size: 11px;
        }

        @media (max-width: 576px) {
            body {
                padding: 18px 12px;
            }

            .machine-card {
                border-radius: 19px;
            }

            .card-body-custom {
                padding: 25px 20px;
            }

            .card-header-custom h1 {
                font-size: 24px;
            }

            .button-area {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

    <main class="machine-card">

        <section class="top-brand">
            <div class="brand-icon">
                <i class="fa-solid fa-gears"></i>
            </div>
            <h2>SMART TOOL ROOM</h2>
            <p>Production Management System</p>
        </section>

        <header class="card-header-custom">
            <div class="header-icon">
                <i class="fa-solid fa-industry"></i>
            </div>
            <h1>Add Machine</h1>
            <p>Register a new machine in the production system</p>
        </header>

        <section class="card-body-custom">

            <div class="mb-3">
                <label for="machineName" class="form-label">
                    Machine Name <span class="required">*</span>
                </label>

                <div class="input-wrapper">
                    <i class="fa-solid fa-gears"></i>
                    <input
                        type="text"
                        id="machineName"
                        class="form-control"
                        placeholder="Enter machine name"
                        autocomplete="off"
                        required>
                </div>
            </div>

            <div class="mb-3">
                <label for="machineType" class="form-label">
                    Machine Type <span class="required">*</span>
                </label>

                <div class="input-wrapper">
                    <i class="fa-solid fa-screwdriver-wrench"></i>
                    <input
                        type="text"
                        id="machineType"
                        class="form-control"
                        placeholder="e.g. CNC, Lathe, Milling"
                        autocomplete="off"
                        required>
                </div>
                <div class="field-hint">
                    Enter the machine category or type.
                </div>
            </div>

            <div class="mb-3">
                <label for="status" class="form-label">
                    Machine Status <span class="required">*</span>
                </label>

                <div class="input-wrapper">
                    <i class="fa-solid fa-circle-check"></i>
                    <select id="status" class="form-select" required>
                        <option value="Available">Available</option>
                        <option value="Busy">Busy</option>
                        <option value="Maintenance">Maintenance</option>
                    </select>
                </div>

                <div class="status-pill">
                    <i class="fa-solid fa-shield-halved"></i>
                    Ensure machine details are correct
                </div>
            </div>

            <div class="button-area">
                <button type="button" class="btn-add" onclick="addMachine()">
                    <i class="fa-solid fa-plus me-2"></i>
                    Add Machine
                </button>

                <button type="button" class="btn-back"
                        onclick="window.location.href='AdminDashboard.jsp'">
                    <i class="fa-solid fa-arrow-left me-2"></i>
                    Back
                </button>
            </div>

        </section>

        <footer class="card-footer-custom">
            Smart Tool Room &amp; Production Management System
        </footer>

    </main>

    <!-- Keep the existing JavaScript functionality -->
    <script src="js/machine.js"></script>

</body>
</html>
