
"use strict";

var INVOICE_API = "http://localhost:8082/invoice";
var PAYMENT_API = "http://localhost:8082/payment";

document.addEventListener("DOMContentLoaded", function () {

    console.log("AddPayment.js loaded successfully");

    var invoiceDropdown = document.getElementById("invoiceId");
    var amountField = document.getElementById("paidAmount");
    var paymentMode = document.getElementById("paymentMode");
    var paymentForm = document.getElementById("paymentForm");
    var receiveButton = document.getElementById("receivePaymentBtn");
    var resetButton = document.getElementById("resetBtn");

    if (!invoiceDropdown || !amountField || !paymentForm) {
        console.error("Required payment form elements were not found.");
        return;
    }

    // Load invoices when the page opens
    loadInvoices();

    // Automatically fill amount when invoice is selected
    invoiceDropdown.addEventListener("change", function () {

        var selectedOption =
            invoiceDropdown.options[invoiceDropdown.selectedIndex];

        if (
            selectedOption &&
            selectedOption.dataset.amount !== undefined
        ) {
            amountField.value =
                Number(selectedOption.dataset.amount).toFixed(2);

            amountField.disabled = false;
        } else {
            amountField.value = "";
            amountField.disabled = true;
        }

        clearMessage();
    });

    // Reset form
    if (resetButton) {
        resetButton.addEventListener("click", function () {

            setTimeout(function () {
                clearMessage();
                amountField.value = "";
                amountField.disabled = true;
                loadInvoices();
            }, 0);

        });
    }

    // Submit payment
    paymentForm.addEventListener("submit", function (event) {

        event.preventDefault();

        var invoiceId = Number(invoiceDropdown.value);
        var amount = Number(amountField.value);
        var selectedMode = paymentMode ? paymentMode.value : "";

        if (!invoiceDropdown.value ||
            !Number.isInteger(invoiceId) ||
            invoiceId <= 0) {

            showMessage("Please select an invoice.", "warning");
            return;
        }

        if (!Number.isFinite(amount) || amount <= 0) {
            showMessage("Please enter a valid payment amount.", "warning");
            return;
        }

        if (!selectedMode) {
            showMessage("Please select a payment mode.", "warning");
            return;
        }

        var selectedOption =
            invoiceDropdown.options[invoiceDropdown.selectedIndex];

        var invoiceAmount = Number(selectedOption.dataset.amount);

        if (amount > invoiceAmount) {
            showMessage(
                "Payment amount cannot exceed the invoice amount.",
                "warning"
            );
            return;
        }

        /*
         * Current backend Payment model accepts invoiceId and amount.
         * paymentMode is not currently saved by the backend.
         */
        var paymentData = {
            invoiceId: invoiceId,
            amount: amount
        };

        console.log("Submitting payment:", paymentData);

        var originalButtonHTML = receiveButton.innerHTML;

        receiveButton.disabled = true;
        receiveButton.innerHTML =
            '<span class="spinner-border spinner-border-sm me-2"></span>' +
            'Processing...';

        fetch(PAYMENT_API + "/make", {
            method: "POST",
            headers: {
                "Content-Type": "application/json",
                "Accept": "application/json"
            },
            body: JSON.stringify(paymentData)
        })
        .then(function (response) {

            if (!response.ok) {
                throw new Error("Payment API returned HTTP " + response.status);
            }

            return response.text();
        })
        .then(function (result) {

            var rowsInserted = Number(result.trim());

            if (!Number.isFinite(rowsInserted) || rowsInserted < 1) {
                throw new Error("Payment was not saved successfully.");
            }

            showMessage(
                "Payment received successfully for Invoice #" + invoiceId + ".",
                "success"
            );

            paymentForm.reset();
            amountField.value = "";
            amountField.disabled = true;

            loadInvoices();
        })
        .catch(function (error) {

            console.error("Payment submission error:", error);

            showMessage(
                error.message || "Payment failed. Please try again.",
                "danger"
            );
        })
        .finally(function () {

            receiveButton.disabled = false;
            receiveButton.innerHTML = originalButtonHTML;
        });
    });

});


// ===================================================
// LOAD INVOICES
// ===================================================

function loadInvoices() {

    var dropdown = document.getElementById("invoiceId");
    var amountField = document.getElementById("paidAmount");

    dropdown.disabled = true;
    amountField.disabled = true;

    dropdown.innerHTML =
        '<option value="">Loading invoices...</option>';

    console.log("Fetching:", INVOICE_API + "/all");

    fetch(INVOICE_API + "/all", {
        method: "GET",
        headers: {
            "Accept": "application/json"
        },
        cache: "no-store"
    })
    .then(function (response) {

        console.log("Invoice API status:", response.status);

        if (!response.ok) {
            throw new Error("Invoice API returned HTTP " + response.status);
        }

        return response.json();
    })
    .then(function (invoices) {

        console.log("Invoice API response:", invoices);

        dropdown.innerHTML =
            '<option value="">-- Select Invoice --</option>';

        if (!Array.isArray(invoices) || invoices.length === 0) {

            dropdown.innerHTML =
                '<option value="">No invoices available</option>';

            showMessage("warning", "No invoices are available.");
            return;
        }

        var validInvoices = 0;

        invoices.forEach(function (invoice) {

            var invoiceId = invoice.invoiceId;
            var jobId = invoice.jobId;
            var amount = Number(invoice.amount);

            if (
                invoiceId == null ||
                !Number.isFinite(amount) ||
                amount < 0
            ) {
                console.error("Invalid invoice data:", invoice);
                return;
            }

            var option = document.createElement("option");

            option.value = invoiceId;

            option.textContent =
                "Invoice #" + invoiceId +
                " | Job #" + (jobId == null ? "-" : jobId) +
                " | ₹ " + amount.toFixed(2);

            option.dataset.amount = amount;

            dropdown.appendChild(option);

            validInvoices++;
        });

        if (validInvoices === 0) {

            dropdown.innerHTML =
                '<option value="">No valid invoices found</option>';

            showMessage("danger", "Invoice data is invalid.");
            return;
        }

        dropdown.disabled = false;

        clearMessage();

        console.log(
            "Invoice dropdown populated with " +
            validInvoices + " invoices."
        );
    })
    .catch(function (error) {

        console.error("Invoice loading failed:", error);

        dropdown.innerHTML =
            '<option value="">Failed to load invoices</option>';

        dropdown.disabled = false;

        showMessage(
            "Unable to load invoices. Check the browser Console and Network tab.",
            "danger"
        );
    });
}


// ===================================================
// SHOW MESSAGE
// ===================================================

function showMessage(message, type) {

    var messageBox = document.getElementById("paymentMessage");

    if (!messageBox) {
        alert(message);
        return;
    }

    messageBox.className = "alert alert-" + type + " mt-3";
    messageBox.textContent = message;
    messageBox.style.display = "block";
}


// ===================================================
// CLEAR MESSAGE
// ===================================================

function clearMessage() {

    var messageBox = document.getElementById("paymentMessage");

    if (messageBox) {
        messageBox.textContent = "";
        messageBox.className = "";
        messageBox.style.display = "none";
    }
}
