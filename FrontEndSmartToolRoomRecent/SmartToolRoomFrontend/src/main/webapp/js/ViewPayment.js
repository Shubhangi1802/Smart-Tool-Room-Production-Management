
"use strict";

var PAYMENT_API = "http://localhost:8082/payment";
var allPayments = [];

document.addEventListener("DOMContentLoaded", function () {

    console.log("ViewPayment.js loaded");

    var refreshButton = document.getElementById("refreshPayments");
    var searchInput = document.getElementById("searchPaymentId");

    if (refreshButton) {
        refreshButton.addEventListener("click", loadPayments);
    }

    if (searchInput) {
        searchInput.addEventListener("input", function () {
            displayPayments(allPayments);
        });
    }

    loadPayments();
});


// =====================================================
// LOAD PAYMENTS
// =====================================================

function loadPayments() {

    var tableBody = document.getElementById("paymentTableBody");

    if (!tableBody) {
        console.error("paymentTableBody element not found.");
        return;
    }

    tableBody.innerHTML =
        '<tr><td colspan="5" class="empty-cell">' +
        '<i class="bi bi-arrow-repeat"></i> ' +
        'Loading payment records...</td></tr>';

    fetch(PAYMENT_API + "/view", {
        method: "GET",
        headers: {
            "Accept": "application/json"
        },
        cache: "no-store"
    })
    .then(function (response) {

        if (!response.ok) {
            throw new Error("HTTP Error: " + response.status);
        }

        return response.json();
    })
    .then(function (payments) {

        console.log("Payment API response:", payments);

        if (!Array.isArray(payments)) {
            throw new Error("Unexpected payment response format.");
        }

        allPayments = payments;

        updateSummary(payments);
        displayPayments(payments);

        showMessage(
            "Loaded " + payments.length + " payment record(s).",
            "success"
        );
    })
    .catch(function (error) {

        console.error("Payment loading error:", error);

        tableBody.innerHTML =
            '<tr><td colspan="5" class="empty-cell">' +
            '<i class="bi bi-exclamation-circle"></i> ' +
            'Unable to load payment records. Check backend API.' +
            '</td></tr>';

        setText("totalPayments", "0");
        setText("totalRevenue", "₹ 0.00");
        setText("latestPayment", "—");
        setText("recordCount", "0 records");
        setText("showingRecords", "Unable to load records");

        showMessage(error.message, "danger");
    });
}


// =====================================================
// UPDATE SUMMARY CARDS
// =====================================================

function updateSummary(payments) {

    var total = 0;
    var latestId = null;

    payments.forEach(function (payment) {

        total += Number(payment.amount) || 0;

        var id = Number(payment.paymentId);

        if (!isNaN(id) &&
            (latestId === null || id > latestId)) {
            latestId = id;
        }
    });

    setText("totalPayments", payments.length);
    setText("totalRevenue", formatCurrency(total));

    setText(
        "latestPayment",
        latestId === null ? "—" : "#" + latestId
    );

    setText(
        "recordCount",
        payments.length +
        (payments.length === 1 ? " record" : " records")
    );
}


// =====================================================
// DISPLAY AND SEARCH PAYMENTS
// =====================================================

function displayPayments(payments) {

    var tableBody = document.getElementById("paymentTableBody");
    var searchInput = document.getElementById("searchPaymentId");

    if (!tableBody) {
        return;
    }

    var searchText = "";

    if (searchInput) {
        searchText = searchInput.value.toLowerCase().trim();
    }

    tableBody.innerHTML = "";

    var filteredPayments = payments.filter(function (payment) {

        var paymentId = String(
            payment.paymentId === null ||
            payment.paymentId === undefined
                ? ""
                : payment.paymentId
        );

        var invoiceId = String(
            payment.invoiceId === null ||
            payment.invoiceId === undefined
                ? ""
                : payment.invoiceId
        );

        return paymentId.toLowerCase().indexOf(searchText) !== -1 ||
               invoiceId.toLowerCase().indexOf(searchText) !== -1;
    });

    if (filteredPayments.length === 0) {

        var message = searchText !== ""
            ? "No payments match your search."
            : "No payment records found.";

        tableBody.innerHTML =
            '<tr><td colspan="5" class="empty-cell">' +
            '<i class="bi bi-inbox"></i> ' +
            escapeHTML(message) +
            '</td></tr>';

        setText("showingRecords", "Showing 0 records");
        return;
    }

    filteredPayments.forEach(function (payment) {

        var row = document.createElement("tr");

        var paymentId = payment.paymentId;
        var invoiceId = payment.invoiceId;
        var amount = Number(payment.amount);

        var paymentDate = payment.paymentDate || "Not available";
        var paymentMode = payment.paymentMode || "Not available";

        row.innerHTML =
            '<td><span class="id-badge">#' +
                escapeHTML(paymentId) +
            '</span></td>' +

            '<td><span class="id-badge invoice-badge">INV-' +
                escapeHTML(invoiceId) +
            '</span></td>' +

            '<td><span class="amount-text">' +
                (!isNaN(amount)
                    ? formatCurrency(amount)
                    : "—") +
            '</span></td>' +

            '<td>' +
                escapeHTML(paymentDate) +
            '</td>' +

            '<td><span class="mode-badge">' +
                escapeHTML(paymentMode) +
            '</span></td>';

        tableBody.appendChild(row);
    });

    setText(
        "showingRecords",
        "Showing " + filteredPayments.length +
        " of " + payments.length + " records"
    );
}


// =====================================================
// FORMAT CURRENCY
// =====================================================

function formatCurrency(amount) {

    var number = Number(amount);

    if (isNaN(number)) {
        number = 0;
    }

    return "₹ " + number.toLocaleString("en-IN", {
        minimumFractionDigits: 2,
        maximumFractionDigits: 2
    });
}


// =====================================================
// ESCAPE HTML
// =====================================================

function escapeHTML(value) {

    if (value === null || value === undefined) {
        return "—";
    }

    return String(value).replace(/[&<>"']/g, function (character) {

        var entities = {
            "&": "&amp;",
            "<": "&lt;",
            ">": "&gt;",
            '"': "&quot;",
            "'": "&#39;"
        };

        return entities[character];
    });
}


// =====================================================
// STATUS MESSAGE
// =====================================================

function showMessage(message, type) {

    var box = document.getElementById("paymentMessage");

    if (!box) {
        console.log(message);
        return;
    }

    box.textContent = message;
    box.className = "alert alert-" + type + " mx-4 mt-3";
    box.classList.remove("d-none");
}


// =====================================================
// SAFE ELEMENT UPDATE
// =====================================================

function setText(id, value) {

    var element = document.getElementById(id);

    if (element) {
        element.textContent = value;
    }
}
