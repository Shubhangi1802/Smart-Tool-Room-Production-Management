function login() {

    let loginData = {

        username: document.getElementById("username").value.trim(),

        password: document.getElementById("password").value.trim()

    };


    // Validation
    if (loginData.username === "" || loginData.password === "") {

        alert("Please enter username and password");

        return;

    }


    // Login API
    fetch("http://localhost:8082/user/login", {

        method: "POST",

        headers: {

            "Content-Type": "application/json"

        },

        body: JSON.stringify(loginData)

    })

    .then(response => {

        if (!response.ok) {

            throw new Error("Login Failed");

        }

        return response.json();

    })

    .then(data => {

        console.log("Login Response:", data);


        // Accept both userId and user_id
        const userId =
            data.userId !== undefined
                ? data.userId
                : data.user_id;


        // Accept role
        const role =
            data.role
                ? data.role.toUpperCase()
                : "";


        if (userId != null) {


            // ADMIN
            if (role === "ADMIN") {

                window.location.href =
                    "AdminDashboard.jsp";

            }


            // CUSTOMER
            else if (role === "CUSTOMER") {

                window.location.href =
                    "CustomerDashboard.jsp";

            }


            // WORKER
            else if (role === "WORKER") {

                window.location.href =
                    "WorkerDashboard.jsp";

            }


            else {

                alert("Invalid User Role: " + data.role);

            }

        }

        else {

            alert("Invalid Username or Password");

        }

    })

    .catch(error => {

        console.error("Login Error:", error);

        alert("Login Failed");

    });

}