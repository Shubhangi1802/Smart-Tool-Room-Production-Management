
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Material Inventory | Smart Tool Room</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">

<style>
:root {
    --navy: #15112f;
    --purple: #6d3ce8;
    --purple-dark: #4b22b7;
    --orange: #ff982f;
    --bg: #f5f4fb;
    --text: #252440;
    --muted: #85849b;
    --border: #e9e6f3;
}

* { box-sizing: border-box; }

body {
    margin: 0;
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
    color: var(--text);
    background:
        radial-gradient(circle at 0% 0%, #e9e3ff, transparent 32%),
        radial-gradient(circle at 100% 100%, #ffefd9, transparent 26%),
        var(--bg);
}

/* HEADER */
.topbar {
    min-height: 82px;
    padding: 15px 4%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    color: white;
    background: linear-gradient(110deg, #17122f, #392078, #6336d3);
    box-shadow: 0 8px 25px rgba(40, 24, 89, .18);
}

.brand {
    display: flex;
    align-items: center;
    gap: 13px;
}

.brand-icon {
    width: 48px;
    height: 48px;
    display: grid;
    place-items: center;
    border-radius: 15px;
    color: #ffc16a;
    background: rgba(255,255,255,.13);
    border: 1px solid rgba(255,255,255,.2);
    font-size: 22px;
}

.brand h1 {
    margin: 0;
    font-size: 21px;
    font-weight: 800;
}

.brand p {
    margin: 4px 0 0;
    color: #e2d8ff;
    font-size: 11px;
}

.header-chip {
    padding: 10px 15px;
    border: 1px solid rgba(255,255,255,.23);
    border-radius: 30px;
    background: rgba(255,255,255,.1);
    font-size: 12px;
    font-weight: 600;
}

/* PAGE */
.main-container {
    width: 92%;
    max-width: 1240px;
    margin: 34px auto 45px;
}

.breadcrumb-line {
    color: var(--muted);
    font-size: 12px;
    margin-bottom: 24px;
}

.breadcrumb-line i { color: var(--purple); }

.page-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 18px;
    margin-bottom: 25px;
}

.page-heading h2 {
    margin: 0 0 7px;
    color: var(--navy);
    font-size: 30px;
    font-weight: 800;
    letter-spacing: -.6px;
}

.page-heading p {
    margin: 0;
    color: var(--muted);
    font-size: 13px;
}

.btn-add {
    display: inline-block;
    padding: 13px 19px;
    border-radius: 11px;
    text-decoration: none;
    color: white;
    font-size: 12px;
    font-weight: 800;
    background: linear-gradient(120deg, #ffad4e, #f58212);
    box-shadow: 0 7px 18px rgba(245,130,18,.23);
    transition: .2s;
}

.btn-add:hover {
    color: white;
    transform: translateY(-2px);
    box-shadow: 0 10px 24px rgba(245,130,18,.32);
}

/* STATISTICS */
.stats-row { margin-bottom: 24px; }

.stat-card {
    position: relative;
    overflow: hidden;
    display: flex;
    align-items: center;
    gap: 16px;
    height: 100%;
    padding: 23px;
    background: rgba(255,255,255,.95);
    border: 1px solid var(--border);
    border-radius: 18px;
    box-shadow: 0 8px 28px rgba(42,31,82,.045);
    transition: .2s;
}

.stat-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 30px rgba(42,31,82,.09);
}

.stat-card:before {
    content: "";
    position: absolute;
    left: 0;
    top: 0;
    bottom: 0;
    width: 4px;
    background: var(--purple);
}

.stat-card.orange:before { background: var(--orange); }

.stat-icon {
    width: 53px;
    height: 53px;
    display: grid;
    place-items: center;
    flex-shrink: 0;
    border-radius: 16px;
    background: #f0eaff;
    color: var(--purple);
    font-size: 21px;
}

.stat-icon.orange-icon {
    color: #df7908;
    background: #fff1df;
}

.stat-label {
    margin-bottom: 5px;
    color: var(--muted);
    font-size: 11px;
    font-weight: 700;
    letter-spacing: .4px;
}

.stat-value {
    color: var(--navy);
    font-size: 28px;
    font-weight: 800;
    line-height: 1.2;
}

/* INVENTORY CARD */
.inventory-card {
    overflow: hidden;
    border: 1px solid var(--border);
    border-radius: 19px;
    background: white;
    box-shadow: 0 12px 35px rgba(42,31,82,.065);
}

.inventory-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 14px;
    padding: 23px 25px;
    border-bottom: 1px solid var(--border);
    background: linear-gradient(120deg, #fff, #fcfaff);
}

.inventory-header h3 {
    margin: 0 0 6px;
    color: var(--navy);
    font-size: 17px;
    font-weight: 800;
}

.inventory-header p {
    margin: 0;
    color: var(--muted);
    font-size: 12px;
}

.status-chip {
    padding: 8px 12px;
    border-radius: 30px;
    color: #14804b;
    background: #e6f8ed;
    font-size: 11px;
    font-weight: 700;
}

/* SEARCH */
.toolbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 14px;
    padding: 19px 25px;
}

.search-box {
    position: relative;
    width: 100%;
    max-width: 430px;
}

.search-box i {
    position: absolute;
    top: 50%;
    left: 14px;
    transform: translateY(-50%);
    color: #9387b3;
}

.search-box input {
    width: 100%;
    height: 45px;
    padding: 10px 15px 10px 41px;
    border: 1px solid #e1dcef;
    border-radius: 11px;
    background: #fcfbff;
    outline: none;
    font-size: 12px;
}

.search-box input:focus {
    border-color: var(--purple);
    box-shadow: 0 0 0 3px rgba(109,60,232,.1);
    background: white;
}

.toolbar-buttons {
    display: flex;
    gap: 9px;
}

.btn-refresh, .btn-clear {
    padding: 11px 14px;
    border-radius: 10px;
    font-size: 11px;
    font-weight: 700;
    transition: .2s;
}

.btn-refresh {
    color: white;
    background: var(--purple);
    border: 1px solid var(--purple);
}

.btn-refresh:hover {
    background: var(--purple-dark);
    color: white;
}

.btn-clear {
    color: #655b7b;
    background: white;
    border: 1px solid #e3deef;
}

.btn-clear:hover { background: #f5f1ff; }

/* TABLE */
.table-wrap { padding: 0 22px; }

.inventory-table {
    width: 100%;
    min-width: 650px;
    margin: 0;
    vertical-align: middle;
}

.inventory-table thead th {
    padding: 16px 15px;
    border: 0;
    background: var(--navy);
    color: white;
    font-size: 11px;
    font-weight: 700;
    white-space: nowrap;
}

.inventory-table thead th:first-child {
    border-radius: 10px 0 0 0;
}

.inventory-table thead th:last-child {
    border-radius: 0 10px 0 0;
}

.inventory-table tbody td {
    padding: 16px 15px;
    border-bottom: 1px solid #efedf6;
    color: #55516d;
    font-size: 12px;
}

.inventory-table tbody tr {
    transition: background .18s;
}

.inventory-table tbody tr:hover { background: #faf8ff; }

.id-tag {
    display: inline-block;
    min-width: 32px;
    text-align: center;
    padding: 7px 9px;
    border-radius: 8px;
    color: #5b32c2;
    background: #f0eaff;
    font-weight: 800;
}

.name-text {
    color: #26203f;
    font-weight: 700;
}

.qty-tag {
    display: inline-block;
    padding: 7px 12px;
    border-radius: 30px;
    color: #137647;
    background: #e4f8ed;
    font-weight: 800;
}

.action-btn {
    border: 0;
    padding: 8px 11px;
    margin: 2px;
    border-radius: 8px;
    font-size: 11px;
    font-weight: 700;
    transition: .2s;
}

.edit-btn {
    color: #875000;
    background: #fff0d3;
}

.edit-btn:hover { background: #ffe0a0; }

.delete-btn {
    color: #b42318;
    background: #ffebea;
}

.delete-btn:hover { background: #ffd7d4; }

.table-footer {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
    padding: 18px 25px;
    color: var(--muted);
    font-size: 11px;
}

.footer-link {
    color: var(--purple);
    font-weight: 700;
    text-decoration: none;
}

.footer-link:hover { color: var(--purple-dark); }

.empty-state {
    text-align: center;
    padding: 40px 15px !important;
    color: var(--muted) !important;
}

.empty-state i {
    display: block;
    margin-bottom: 10px;
    color: #a89bc8;
    font-size: 28px;
}

.page-footer {
    margin-top: 24px;
    color: #9690a9;
    text-align: center;
    font-size: 11px;
}

@media(max-width:650px) {
    .topbar { padding: 14px 18px; }
    .header-chip { display: none; }
    .main-container { width: 94%; margin-top: 23px; }
    .page-heading h2 { font-size: 25px; }
    .inventory-header, .toolbar { padding: 16px; }
    .table-wrap { padding: 0 10px; }
    .toolbar-buttons { width: 100%; }
    .toolbar-buttons button { flex: 1; }
    .table-footer { padding: 15px 16px; }
}
</style>
</head>

<body onload="viewMaterials()">

<header class="topbar">
    <div class="brand">
        <div class="brand-icon"><i class="fa-solid fa-gears"></i></div>
        <div>
            <h1>Smart Tool Room</h1>
            <p>Production Management System</p>
        </div>
    </div>

    <div class="header-chip">
        <i class="fa-solid fa-boxes-stacked me-2"></i>
        Inventory Management
    </div>
</header>

<main class="main-container">

    <div class="breadcrumb-line">
        <i class="fa-solid fa-house me-1"></i>
        Inventory <span class="mx-2">/</span>
        Materials <span class="mx-2">/</span>
        <strong>View Materials</strong>
    </div>

    <section class="page-heading">
        <div>
            <h2>Material Inventory</h2>
            <p>Manage stock, review quantities and maintain material records.</p>
        </div>
        <a href="AddMaterial.jsp" class="btn-add">
            <i class="fa-solid fa-plus me-2"></i>Add Material
        </a>
    </section>

    <section class="row g-3 stats-row">
        <div class="col-md-6">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-boxes-stacked"></i>
                </div>
                <div>
                    <div class="stat-label">TOTAL MATERIAL TYPES</div>
                    <div class="stat-value" id="totalMaterials">—</div>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="stat-card orange">
                <div class="stat-icon orange-icon">
                    <i class="fa-solid fa-cubes-stacked"></i>
                </div>
                <div>
                    <div class="stat-label">TOTAL STOCK QUANTITY</div>
                    <div class="stat-value" id="totalStock">—</div>
                </div>
            </div>
        </div>
    </section>

    <section class="inventory-card">
        <div class="inventory-header">
            <div>
                <h3>
                    <i class="fa-solid fa-list-check me-2" style="color:#6d3ce8"></i>
                    All Materials
                </h3>
                <p>Search, edit or remove inventory records.</p>
            </div>

            <span class="status-chip">
                <i class="fa-solid fa-circle-check me-1"></i>
                Inventory Records
            </span>
        </div>

        <div class="toolbar">
            <div class="search-box">
                <i class="fa-solid fa-magnifying-glass"></i>
                <input type="text" id="materialSearch"
                    placeholder="Search by material ID or name..."
                    oninput="filterMaterials()">
            </div>

            <div class="toolbar-buttons">
                <button type="button" class="btn-clear" onclick="clearMaterialSearch()">
                    <i class="fa-solid fa-xmark me-1"></i>Clear
                </button>
                <button type="button" class="btn-refresh" onclick="viewMaterials()">
                    <i class="fa-solid fa-rotate me-1"></i>Refresh
                </button>
            </div>
        </div>

        <div class="table-responsive table-wrap">
            <table class="table inventory-table">
                <thead>
                    <tr>
                        <th>Material ID</th>
                        <th>Material Name</th>
                        <th>Available Quantity</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody id="materialTableBody">
                    <tr>
                        <td colspan="4" class="empty-state">
                            <i class="fa-solid fa-spinner fa-spin"></i>
                            Loading materials...
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="table-footer">
            <span id="materialCount">Loading materials...</span>
            <a href="AddMaterial.jsp" class="footer-link">
                <i class="fa-solid fa-plus me-1"></i>Add another material
            </a>
        </div>
    </section>

    <footer class="page-footer">
        Smart Tool Room &amp; Production Management System
    </footer>
</main>

<script src="js/Material.js"></script>

<script>
function clearMaterialSearch() {
    document.getElementById("materialSearch").value = "";
    filterMaterials();
}

function filterMaterials() {
    var query = document.getElementById("materialSearch")
        .value.trim().toLowerCase();

    var rows = document.querySelectorAll(
        "#materialTableBody tr[data-material-row='true']"
    );

    var visible = 0;

    rows.forEach(function(row) {
        var matches = row.textContent.toLowerCase().includes(query);
        row.style.display = matches ? "" : "none";
        if (matches) visible++;
    });

    document.getElementById("materialCount").textContent =
        "Showing " + visible + " of " + rows.length + " materials";
}

function escapeMaterialHtml(value) {
    return String(value == null ? "" : value).replace(/[&<>"']/g, function(ch) {
        var map = {
            "&": "&amp;",
            "<": "&lt;",
            ">": "&gt;",
            '"': "&quot;",
            "'": "&#39;"
        };
        return map[ch];
    });
}

/* Preserve the existing API calls and CRUD functions in Material.js. */
(function() {
    var originalViewMaterials = window.viewMaterials;

    if (typeof originalViewMaterials !== "function") {
        console.error("viewMaterials() not found in js/Material.js");
        return;
    }

    window.viewMaterials = function() {
        var body = document.getElementById("materialTableBody");

        body.innerHTML =
            '<tr><td colspan="4" class="empty-state">' +
            '<i class="fa-solid fa-spinner fa-spin"></i>' +
            'Loading materials...</td></tr>';

        var observer = new MutationObserver(function() {
            var rows = Array.from(body.querySelectorAll("tr"));
            var validRows = rows.filter(function(row) {
                return row.querySelectorAll("td").length >= 4;
            });

            if (validRows.length === 0) {
                if (/no material|failed|unable|error/i.test(body.textContent)) {
                    document.getElementById("totalMaterials").textContent = "0";
                    document.getElementById("totalStock").textContent = "0";
                    document.getElementById("materialCount").textContent =
                        "No material records found";
                    observer.disconnect();
                }
                return;
            }

            var totalQuantity = 0;

            validRows.forEach(function(row) {
                row.setAttribute("data-material-row", "true");
                var cells = row.querySelectorAll("td");

                if (cells[0] && !cells[0].querySelector(".id-tag")) {
                    cells[0].innerHTML =
                        '<span class="id-tag">' +
                        escapeMaterialHtml(cells[0].textContent.trim()) +
                        '</span>';
                }

                if (cells[1] && !cells[1].querySelector(".name-text")) {
                    cells[1].innerHTML =
                        '<span class="name-text">' +
                        escapeMaterialHtml(cells[1].textContent.trim()) +
                        '</span>';
                }

                if (cells[2] && !cells[2].querySelector(".qty-tag")) {
                    cells[2].innerHTML =
                        '<span class="qty-tag">' +
                        escapeMaterialHtml(cells[2].textContent.trim()) +
                        '</span>';
                }

                var quantity = parseInt(cells[2].textContent.trim(), 10);
                if (!isNaN(quantity)) totalQuantity += quantity;

                if (cells[3]) {
                    cells[3].querySelectorAll("button, a").forEach(function(btn) {
                        var label = btn.textContent.trim().toLowerCase();

                        if (label.includes("edit")) {
                            btn.classList.add("action-btn", "edit-btn");
                        } else if (label.includes("delete")) {
                            btn.classList.add("action-btn", "delete-btn");
                        }
                    });
                }
            });

            document.getElementById("totalMaterials").textContent =
                validRows.length;

            document.getElementById("totalStock").textContent =
                totalQuantity.toLocaleString();

            filterMaterials();
            observer.disconnect();
        });

        observer.observe(body, { childList: true, subtree: true });

        try {
            originalViewMaterials.apply(this, arguments);
        } catch (error) {
            observer.disconnect();
            console.error("Unable to load materials:", error);
        }
    };
})();
</script>

</body>
</html>
