
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Assign Skill | Smart Tool Room</title>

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
            font-family: "Segoe UI", Arial, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 18px;
            background:
                radial-gradient(circle at 10% 10%, rgba(168, 85, 247, .16), transparent 32%),
                radial-gradient(circle at 90% 85%, rgba(124, 58, 237, .16), transparent 35%),
                linear-gradient(135deg, #f8f5ff, #eeebff);
        }

        .skill-card {
            width: 100%;
            max-width: 510px;
            overflow: hidden;
            background: rgba(255, 255, 255, .98);
            border: 1px solid rgba(139, 92, 246, .18);
            border-radius: 24px;
            box-shadow: 0 25px 70px rgba(76, 29, 149, .17);
            transition: transform .25s ease, box-shadow .25s ease;
        }

        .skill-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 30px 80px rgba(76, 29, 149, .22);
        }

        .card-header-custom {
            position: relative;
            overflow: hidden;
            padding: 35px 25px 32px;
            text-align: center;
            color: #fff;
            background: linear-gradient(130deg, #35106e, #6d28d9 58%, #9333ea);
        }

        .card-header-custom::before,
        .card-header-custom::after {
            content: "";
            position: absolute;
            border: 1px solid rgba(255, 255, 255, .14);
            border-radius: 50%;
            pointer-events: none;
        }

        .card-header-custom::before {
            width: 180px;
            height: 180px;
            top: -115px;
            right: -35px;
        }

        .card-header-custom::after {
            width: 125px;
            height: 125px;
            bottom: -95px;
            left: -35px;
        }

        .header-icon {
            position: relative;
            z-index: 1;
            width: 66px;
            height: 66px;
            margin: 0 auto 15px;
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 27px;
            color: #fff;
            background: rgba(255, 255, 255, .15);
            border: 1px solid rgba(255, 255, 255, .28);
            box-shadow: 0 8px 24px rgba(25, 10, 55, .15);
        }

        .card-header-custom h3 {
            position: relative;
            z-index: 1;
            margin: 0;
            font-size: 27px;
            font-weight: 750;
            letter-spacing: -.5px;
        }

        .card-header-custom p {
            position: relative;
            z-index: 1;
            margin: 9px 0 0;
            color: #e9ddff;
            font-size: 13px;
        }

        .card-body-custom {
            padding: 34px 32px;
        }

        .form-label {
            margin-bottom: 11px;
            color: #35105f;
            font-size: 14px;
            font-weight: 700;
        }

        .required {
            color: #ef4444;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #7c3aed;
            font-size: 16px;
            pointer-events: none;
        }

        .form-control {
            width: 100%;
            height: 52px;
            padding: 0 16px 0 45px;
            color: #26143f;
            font-size: 14px;
            background: #fbfaff;
            border: 1px solid #ddd2f7;
            border-radius: 12px;
            box-shadow: none;
            transition: border-color .2s ease, box-shadow .2s ease,
                        background .2s ease;
        }

        .form-control::placeholder {
            color: #a39ab4;
        }

        .form-control:hover {
            border-color: #bba4ee;
        }

        .form-control:focus {
            background: #fff;
            border-color: #8b5cf6;
            box-shadow: 0 0 0 4px rgba(139, 92, 246, .13);
            outline: none;
        }

        .button-area {
            display: flex;
            gap: 13px;
            margin-top: 27px;
        }

        .btn-assign,
        .btn-back {
            flex: 1;
            min-height: 49px;
            border: 0;
            border-radius: 12px;
            font-family: inherit;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: transform .2s ease, box-shadow .2s ease,
                        background .2s ease;
        }

        .btn-assign {
            color: #fff;
            background: linear-gradient(120deg, #7c3aed, #9333ea);
            box-shadow: 0 8px 18px rgba(124, 58, 237, .23);
        }

        .btn-assign:hover {
            color: #fff;
            background: linear-gradient(120deg, #6d28d9, #7e22ce);
            transform: translateY(-2px);
            box-shadow: 0 12px 24px rgba(124, 58, 237, .3);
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
            padding: 16px 12px;
            text-align: center;
            color: #87799e;
            font-size: 11px;
            background: #faf8ff;
            border-top: 1px solid #eee7fb;
        }

        @media (max-width: 576px) {
            body {
                padding: 18px 12px;
            }

            .skill-card {
                border-radius: 19px;
            }

            .card-header-custom {
                padding: 28px 20px;
            }

            .card-header-custom h3 {
                font-size: 24px;
            }

            .card-body-custom {
                padding: 26px 20px;
            }

            .button-area {
                flex-direction: column;
            }

            .btn-assign,
            .btn-back {
                width: 100%;
            }
        }
    </style>
</head>

<body>

    <div class="skill-card">

        <!-- Header -->
        <div class="card-header-custom">
            <div class="header-icon">
                <i class="fa-solid fa-screwdriver-wrench"></i>
            </div>

            <h3>Assign Skill</h3>
            <p>Assign a technical skill to the worker</p>
        </div>

        <!-- Form Body -->
        <div class="card-body-custom">

            <input type="hidden" id="worker_id">

            <div class="mb-3">
                <label for="skill" class="form-label">
                    Worker Skill <span class="required">*</span>
                </label>

                <div class="input-wrapper">
                    <i class="fa-solid fa-gears"></i>

                    <input
                        type="text"
                        id="skill"
                        class="form-control"
                        placeholder="Enter worker skill"
                        autocomplete="off"
                        required>
                </div>
            </div>

            <!-- Buttons -->
            <div class="button-area">

                <button
                    type="button"
                    class="btn-assign"
                    onclick="assignSkill()">
                    <i class="fa-solid fa-check me-2"></i>
                    Assign Skill
                </button>

                <button
                    type="button"
                    class="btn-back"
                    onclick="window.location.href='ViewWorker.jsp'">
                    <i class="fa-solid fa-arrow-left me-2"></i>
                    Back
                </button>

            </div>
        </div>

        <!-- Footer -->
        <div class="card-footer-custom">
            Smart Tool Room &amp; Production Management System
        </div>

    </div>

    <!-- Existing JavaScript -->
    <script src="js/worker.js"></script>

    <script>
        const params = new URLSearchParams(window.location.search);
        const id = params.get("id");

        document.getElementById("worker_id").value = id || "";
    </script>

</body>
</html>
