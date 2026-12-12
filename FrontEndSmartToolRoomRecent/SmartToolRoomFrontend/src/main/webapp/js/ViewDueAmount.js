document.addEventListener("DOMContentLoaded", function () {

    console.log("ViewDueAmount.js Loaded");


    // ==========================================
    // LOAD DUE DETAILS
    // ==========================================

    fetch("http://localhost:8082/payment/duedetails")

        .then(response => {

            if (!response.ok) {
                throw new Error("HTTP Error: " + response.status);
            }

            return response.json();
        })

        .then(data => {

            console.log("Due Details Data:", data);

            let tableBody =
                document.getElementById("dueTableBody");

            let totalDue = 0;

            tableBody.innerHTML = "";


            // ==========================================
            // NO DATA
            // ==========================================

            if (!data || data.length === 0) {

                tableBody.innerHTML = `
                    <tr>
                        <td colspan="4"
                            class="text-center text-success">

                            No Due Amount

                        </td>
                    </tr>
               ` ;

                document.getElementById("totalDue").innerHTML =
                    "₹ 0.00";

                return;
            }


            // ==========================================
            // DISPLAY DATA
            // ==========================================

            data.forEach(item => {

                let invoiceId =
                    item.invoice_id;

                let invoiceAmount =
                    parseFloat(item.invoice_amount || 0);

                let paidAmount =
                    parseFloat(item.paid_amount || 0);

                let dueAmount =
                    parseFloat(item.due_amount || 0);


                totalDue += dueAmount;


                // ==========================================
                // CREATE TABLE ROW
                // ==========================================

                let row =
                    document.createElement("tr");


                row.innerHTML = `
                    
                    <td>
                        ${invoiceId}
                    </td>

                    <td>
                        ₹ ${invoiceAmount.toFixed(2)}
                    </td>

                    <td>
                        ₹ ${paidAmount.toFixed(2)}
                    </td>

                    <td>
                        <strong>
                            ₹ ${dueAmount.toFixed(2)}
                        </strong>
                    </td>

                `;


                tableBody.appendChild(row);

            });


            // ==========================================
            // SHOW TOTAL DUE
            // ==========================================

            document.getElementById("totalDue").innerHTML =
                "₹ " + totalDue.toFixed(2);

        })


        // ==========================================
        // ERROR HANDLING
        // ==========================================

        .catch(error => {

            console.error(
                "Due Details Error:",
                error
            );


            document.getElementById("dueTableBody").innerHTML = `
                
                <tr>
                    <td colspan="4"
                        class="text-center text-danger">

                        Unable to load due amount details.

                    </td>
                </tr>

           ` ;


            document.getElementById("totalDue").innerHTML =
                "₹ 0.00";

        });

});