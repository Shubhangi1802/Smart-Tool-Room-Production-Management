document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // 1. TOTAL CUSTOMER COUNT
    // ==========================================

    fetch("http://localhost:8082/customer/count")

        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to load customer count");
            }

            return response.json();
        })

        .then(data => {

            console.log("Total Customers:", data);

            document.getElementById("totalCustomers").innerHTML = 
                data;

        })

        .catch(error => {

            console.log("Customer Count Error:", error);

            document.getElementById("totalCustomers").innerHTML = 
                "0";

        });


    // ==========================================
    // 2. LOAD CUSTOMER DETAILS
    // ==========================================

    fetch("http://localhost:8082/customer/view")

        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to load customers");
            }

            return response.json();
        })

        .then(data => {

            console.log("Customer Data:", data);

            let tableBody =
                document.getElementById("customerTableBody");

            tableBody.innerHTML = "";


            // ==========================================
            // NO CUSTOMER RECORD
            // ==========================================

            if (!data || data.length === 0) {

                tableBody.innerHTML = `
                    <tr>
                        <td colspan="4"
                            class="text-center">
                            No customer records found.
                        </td>
                    </tr>
               ` ;

                return;
            }


            // ==========================================
            // DISPLAY CUSTOMER DATA
            // ==========================================

            data.forEach(customer => {

                let row = 
                    document.createElement("tr");

                row.innerHTML = `

                    <td>
                        ${customer.customer_id}
                    </td>

                    <td>
                        ${customer.name}
                    </td>

                    <td>
                        ${customer.mobile}
                    </td>

                    <td>
                        ${customer.email}
                    </td>

                `;

                tableBody.appendChild(row);

            });

        })

        .catch(error => {

            console.log("Customer Report Error:", error);

            document.getElementById("customerTableBody").innerHTML = `
                <tr>
                    <td colspan="4"
                        class="text-center text-danger">

                        Unable to load customer details.

                    </td>
                </tr>
            `;

        });

});