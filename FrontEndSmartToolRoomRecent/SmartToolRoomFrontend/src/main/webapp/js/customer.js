// =====================================================
// CUSTOMER MANAGEMENT - customer.js
// Backend: http://localhost:8082
// Frontend: http://localhost:8080
// =====================================================

const CUSTOMER_API = "http://localhost:8082/customer";


// =====================================================
// 1. ADD CUSTOMER
// =====================================================

function addCustomer() {

    const name = document.getElementById("name").value.trim();
    const mobile = document.getElementById("mobile").value.trim();
    const email = document.getElementById("email").value.trim();

    // -------------------------
    // Name Validation
    // -------------------------

    if (name === "") {
        alert("Please enter customer name");
        return false;
    }

    if (!/^[A-Za-z ]+$/.test(name)) {
        alert("Enter valid customer name");
        return false;
    }

    // -------------------------
    // Mobile Validation
    // -------------------------

    if (!/^[0-9]{10}$/.test(mobile)) {
        alert("Mobile number must be exactly 10 digits");
        return false;
    }

    // -------------------------
    // Email Validation
    // -------------------------

    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        alert("Enter valid email");
        return false;
    }

    // -------------------------
    // Customer Object
    // -------------------------

    const customer = {
        name: name,
        mobile: mobile,
        email: email
    };

    // -------------------------
    // API Call
    // -------------------------

    fetch(CUSTOMER_API + "/add", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(customer)
    })

    .then(response => {

        if (!response.ok) {
            throw new Error(
                "Server returned status: " + response.status
            );
        }

        return response.text();
    })

    .then(data => {

        const msg = document.getElementById("msg");

        if (msg) {
            msg.innerHTML = data;
        } else {
            alert(data);
        }

        const form = document.getElementById("customerForm");

        if (form) {
            form.reset();
        }
    })

    .catch(error => {

        console.error("Add Customer Error:", error);

        const msg = document.getElementById("msg");

        if (msg) {
            msg.innerHTML = "Error while adding customer";
        } else {
            alert("Error while adding customer");
        }
    });

    return false;
}


// =====================================================
// 2. VIEW ALL CUSTOMERS
// =====================================================

function viewCustomers() {

    fetch(CUSTOMER_API + "/view")

    .then(response => {

        if (!response.ok) {
            throw new Error(
                "Server returned status: " + response.status
            );
        }

        return response.json();
    })

    .then(data => {

        const customerData =
            document.getElementById("customerData");

        if (!customerData) {
            console.error("customerData element not found");
            return;
        }

        let rows = "";

        // -------------------------
        // No Customers
        // -------------------------

        if (!data || data.length === 0) {

            rows = `
                <tr>
                    <td colspan="5"
                        class="text-center">
                        No customers found
                    </td>
                </tr>
            `;

            customerData.innerHTML = rows;
            return;
        }

        // -------------------------
        // Customer Rows
        // -------------------------

        data.forEach(customer => {

            rows += `
                <tr>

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

                    <td>

                        <button
                            type="button"
                            class="btn btn-success btn-sm me-1"
                            onclick="editCustomer(${customer.customer_id})">

                            Edit

                        </button>

                        <button
                            type="button"
                            class="btn btn-danger btn-sm"
                            onclick="deleteCustomer(${customer.customer_id})">

                            Delete

                        </button>

                    </td>

                </tr>
            `;
        });

        customerData.innerHTML = rows;
    })

    .catch(error => {

        console.error("View Customer Error:", error);

        alert("Error while loading customers");
    });
}


// =====================================================
// 3. OPEN EDIT CUSTOMER PAGE
// =====================================================

function editCustomer(id) {

    if (!id) {
        alert("Invalid customer ID");
        return;
    }

    window.location.href =
        "EditCustomer.jsp?id=" + id;
}


// =====================================================
// 4. LOAD CUSTOMER FOR EDIT
// =====================================================

function loadCustomer() {

    const params =
        new URLSearchParams(window.location.search);

    const id = params.get("id");

    if (!id) {
        alert("Customer ID not found");
        return;
    }

    fetch(CUSTOMER_API + "/search/" + id)

    .then(response => {

        if (!response.ok) {
            throw new Error(
                "Customer not found. Status: "
                + response.status
            );
        }

        return response.json();
    })

    .then(customer => {

        const customerId =
            document.getElementById("customer_id");

        const name =
            document.getElementById("name");

        const mobile =
            document.getElementById("mobile");

        const email =
            document.getElementById("email");


        if (customerId) {
            customerId.value =
                customer.customer_id;
        }

        if (name) {
            name.value =
                customer.name;
        }

        if (mobile) {
            mobile.value =
                customer.mobile;
        }

        if (email) {
            email.value =
                customer.email;
        }
    })

    .catch(error => {

        console.error("Load Customer Error:", error);

        alert("Error while loading customer");
    });
}


// =====================================================
// 5. UPDATE CUSTOMER
// =====================================================

function updateCustomer() {

    const customerId =
        document.getElementById("customer_id").value;

    const name =
        document.getElementById("name").value.trim();

    const mobile =
        document.getElementById("mobile").value.trim();

    const email =
        document.getElementById("email").value.trim();


    // -------------------------
    // Validation
    // -------------------------

    if (name === "") {
        alert("Please enter customer name");
        return false;
    }

    if (!/^[A-Za-z ]+$/.test(name)) {
        alert("Enter valid customer name");
        return false;
    }

    if (!/^[0-9]{10}$/.test(mobile)) {
        alert("Mobile number must be exactly 10 digits");
        return false;
    }

    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        alert("Enter valid email");
        return false;
    }


    // -------------------------
    // Customer Object
    // -------------------------

    const customer = {

        customer_id: customerId,

        name: name,

        mobile: mobile,

        email: email
    };


    // -------------------------
    // PUT API
    // -------------------------

    fetch(CUSTOMER_API + "/edit", {

        method: "PUT",

        headers: {
            "Content-Type": "application/json"
        },

        body: JSON.stringify(customer)

    })

    .then(response => {

        if (!response.ok) {
            throw new Error(
                "Server returned status: "
                + response.status
            );
        }

        return response.text();
    })

    .then(data => {

        const msg =
            document.getElementById("msg");

        if (msg) {

            msg.innerHTML = data;

        } else {

            alert(data);
        }

    })

    .catch(error => {

        console.error("Update Customer Error:", error);

        const msg =
            document.getElementById("msg");

        if (msg) {

            msg.innerHTML =
                "Error while updating customer";

        } else {

            alert("Error while updating customer");
        }
    });
}


// =====================================================
// 6. DELETE CUSTOMER
// =====================================================

function deleteCustomer(id) {

    if (!confirm(
        "Are you sure you want to delete this customer?\n\n" +
        "All related jobs, invoices, payments and materials will also be deleted."
    )) {
        return;
    }

    fetch("http://localhost:8082/customer/delete/" + id, {
        method: "DELETE"
    })
    .then(response => response.text())
    .then(data => {

        if (data.includes("Customer Deleted Successfully")) {

            alert("Customer deleted successfully");

            viewCustomers();

        } else {

            alert(data);
        }
    })
    .catch(error => {

        console.error("Delete Error:", error);

        alert("Error while deleting customer");
    });
}


// =====================================================
// 7. SEARCH CUSTOMER
// =====================================================

function searchCustomer() {

    const searchElement =
        document.getElementById("searchId");

    if (!searchElement) {

        console.error(
            "searchId element not found"
        );

        return;
    }


    const id =
        searchElement.value.trim();


    // -------------------------
    // Validate ID
    // -------------------------

    if (id === "") {

        alert("Please enter Customer ID");

        return;
    }


    if (!/^[0-9]+$/.test(id)) {

        alert("Customer ID must be a number");

        return;
    }


    // -------------------------
    // Search API
    // -------------------------

    fetch(CUSTOMER_API + "/search/" + id)

    .then(response => {

        if (!response.ok) {

            throw new Error(
                "Customer not found. Status: "
                + response.status
            );
        }

        return response.json();
    })

    .then(customer => {

        const customerData =
            document.getElementById("customerData");

        if (!customerData) {

            console.error(
                "customerData element not found"
            );

            return;
        }


        const rows = `

            <tr>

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

                <td>

                    <button
                        type="button"
                        class="btn btn-success btn-sm me-1"
                        onclick="editCustomer(${customer.customer_id})">

                        Edit

                    </button>

                    <button
                        type="button"
                        class="btn btn-danger btn-sm"
                        onclick="deleteCustomer(${customer.customer_id})">

                        Delete

                    </button>

                </td>

            </tr>

        `;

        customerData.innerHTML = rows;
    })

    .catch(error => {

        console.error(
            "Search Customer Error:",
            error
        );

        alert("Customer not found");
    });
}