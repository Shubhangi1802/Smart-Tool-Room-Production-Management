document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // TOTAL REVENUE
    // ==========================================

    fetch("http://localhost:8082/payment/totalrevenue")
        .then(response => response.json())
        .then(data => {

            console.log("Total Revenue:", data);

            document.getElementById("totalRevenue").innerHTML =
                "₹ " + parseFloat(data || 0).toFixed(2);

        })
        .catch(error => {

            console.log("Total Revenue Error:", error);

        });


    // ==========================================
    // TODAY'S REVENUE
    // ==========================================

    fetch("http://localhost:8082/payment/todayrevenue")
        .then(response => response.json())
        .then(data => {

            console.log("Today's Revenue:", data);

            document.getElementById("todayRevenue").innerHTML =
                "₹ " + parseFloat(data || 0).toFixed(2);

        })
        .catch(error => {

            console.log("Today's Revenue Error:", error);

        });


    // ==========================================
    // TOTAL DUE
    // ==========================================

    fetch("http://localhost:8082/payment/totaldue")
        .then(response => response.json())
        .then(data => {

            console.log("Total Due:", data);

            document.getElementById("totalDue").innerHTML =
                "₹ " + parseFloat(data || 0).toFixed(2);

        })
        .catch(error => {

            console.log("Total Due Error:", error);

        });


    // ==========================================
    // PAYMENT HISTORY
    // ==========================================

    fetch("http://localhost:8082/payment/view")
        .then(response => response.json())
        .then(data => {

            console.log("Payment History:", data);

            let tableBody =
                document.getElementById("paymentTableBody");

            tableBody.innerHTML = "";

            // Total Payments
            document.getElementById("totalPayments").innerHTML = 
                data.length;


            // No records
            if (data.length === 0) {

                tableBody.innerHTML = `
                    <tr>
                        <td colspan="5"
                            class="text-center">
                            No payment records found.
                        </td>
                    </tr>
               ` ;

                return;
            }


            // Display payments
            data.forEach(payment => {

                let row =
                    document.createElement("tr");

                row.innerHTML = `

                    <td>
                        ${payment.payment_id}
                    </td>

                    <td>
                        ${payment.invoice_id}
                    </td>

                    <td>
                        ₹ ${parseFloat(
                            payment.paid_amount || 0
                        ).toFixed(2)}
                    </td>

                    <td>
                        ${payment.payment_date || "-"}
                    </td>

                    <td>
                        <span class="badge-mode">
                            ${payment.payment_mode || "-"}
                        </span>
                    </td>

                 ` ;

                tableBody.appendChild(row);

            });

        })
        .catch(error => {

            console.log("Payment History Error:", error);

            document.getElementById("paymentTableBody").innerHTML =  `
                <tr>
                    <td colspan="5"
                        class="text-center text-danger">
                        Unable to load payment history.
                    </td>
                </tr>
          `;

        });

});