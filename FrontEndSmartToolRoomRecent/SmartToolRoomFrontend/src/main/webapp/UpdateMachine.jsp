
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Machine | Smart Tool Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(120deg, #f5f0ea, #eef0fb);
            font-family: Arial, sans-serif;
            color: #291440;
        }

        .page-container {
            width: min(900px, 94%);
            margin: 40px auto;
            background: #fff;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 12px 35px rgba(35, 15, 55, 0.15);
        }

        .page-header {
            background: linear-gradient(120deg, #29113f, #4d176d);
            color: #fff;
            padding: 28px 20px;
            text-align: center;
        }

        .header-icon {
            width: 48px;
            height: 48px;
            margin: 0 auto 10px;
            border-radius: 50%;
            background: rgba(255,255,255,.15);
            border: 1px solid rgba(255,255,255,.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
        }

        .page-header h2 {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 7px;
        }

        .page-header p {
            font-size: 13px;
            margin: 0;
            color: #eee4f8;
        }

        .form-section {
            padding: 28px;
        }

        .section-title {
            font-weight: 700;
            font-size: 15px;
            margin-bottom: 22px;
            color: #40145e;
        }

        .form-label {
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 8px;
            color: #30213e;
        }

        .form-control, .form-select {
            min-height: 43px;
            border: 1px solid #ddd4e7;
            border-radius: 8px;
            font-size: 14px;
        }

        .form-control:focus, .form-select:focus {
            border-color: #63228b;
            box-shadow: 0 0 0 3px rgba(99,34,139,.12);
        }

        .form-control[readonly] {
            background: #f2edf7;
            color: #6a5a77;
        }

        .btn-update {
            background: #4b176a;
            color: white;
            border: none;
            border-radius: 8px;
            min-height: 43px;
            font-weight: 600;
        }

        .btn-update:hover {
            background: #36104f;
            color: white;
        }

        .btn-back {
            background: #e9e3ef;
            color: #42175d;
            border: none;
            border-radius: 8px;
            min-height: 43px;
            font-weight: 600;
        }

        .btn-back:hover {
            background: #dcd0e7;
            color: #321044;
        }

        .required-star {
            color: #dc3545;
        }

        @media (max-width: 576px) {
            .page-container {
                margin: 20px auto;
            }

            .form-section {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

<div class="page-container">

    <div class="page-header">
        <div class="header-icon">⚙</div>
        <h2>Update Machine</h2>
        <p>Edit machine details and manage production status</p>
    </div>

    <div class="form-section">

        <div class="section-title">✎ Machine Information</div>

        <div id="machineMessage" role="alert"
             aria-live="polite" class="mb-3"></div>

        <form id="updateMachineForm">

            <div class="row g-3">

                <div class="col-md-6">
                    <label for="machineId" class="form-label">
                        Machine ID
                    </label>
                    <input type="number" id="machineId"
                           class="form-control" readonly required>
                </div>

                <div class="col-md-6">
                    <label for="machineName" class="form-label">
                        Machine Name <span class="required-star">*</span>
                    </label>
                    <input type="text" id="machineName"
                           class="form-control"
                           placeholder="Enter machine name"
                           maxlength="100" required>
                </div>

                <div class="col-md-6">
                    <label for="machineType" class="form-label">
                        Machine Type <span class="required-star">*</span>
                    </label>
                    <input type="text" id="machineType"
                           class="form-control"
                           placeholder="e.g. CNC, Milling, Lathe"
                           maxlength="100" required>
                </div>

                <div class="col-md-6">
                    <label for="status" class="form-label">
                        Machine Status <span class="required-star">*</span>
                    </label>
                    <select id="status" class="form-select" required>
                        <option value="AVAILABLE">Available</option>
                        <option value="IN_USE">In Use</option>
                        <option value="Busy">Busy</option>
                        <option value="Maintenance">Maintenance</option>
                    </select>
                </div>

                <div class="col-12 mt-4">
                    <button type="submit" id="updateMachineBtn"
                            class="btn btn-update w-100">
                        ✓ &nbsp; Update Machine
                    </button>
                </div>

                <div class="col-12">
                    <button type="button" class="btn btn-back w-100"
                            onclick="window.location.href='ViewMachine.jsp'">
                        ← &nbsp; Back to Machines
                    </button>
                </div>

            </div>
        </form>
    </div>
</div>

<!-- Query parameter prevents the browser from reusing an old cached JS file -->
<script src="js/machine.js?v=3"></script>

</body>
</html>
