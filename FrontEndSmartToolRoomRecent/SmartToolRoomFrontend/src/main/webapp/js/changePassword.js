function changePassword() {

    let username =
        document.getElementById("username").value.trim();

    let oldPassword =
        document.getElementById("oldPassword").value;

    let newPassword =
        document.getElementById("newPassword").value;

    let confirmPassword =
        document.getElementById("confirmPassword").value;


    // ==========================================
    // VALIDATION
    // ==========================================

    if (username === "") {

        alert("Please enter username");
        return;

    }


    if (oldPassword === "") {

        alert("Please enter current password");
        return;

    }


    if (newPassword === "") {

        alert("Please enter new password");
        return;

    }


    if (newPassword.length < 4) {

        alert("New password must contain at least 4 characters");
        return;

    }


    if (confirmPassword === "") {

        alert("Please confirm new password");
        return;

    }


    if (newPassword !== confirmPassword) {

        alert("New password and confirm password do not match");
        return;

    }


    if (oldPassword === newPassword) {

        alert("New password must be different from current password");
        return;

    }


    // ==========================================
    // API REQUEST
    // ==========================================

    let changePasswordData = {

        username: username,
        oldPassword: oldPassword,
        newPassword: newPassword

    };


    fetch("http://localhost:8082/user/change-password", {

        method: "POST",

        headers: {
            "Content-Type": "application/json"
        },

        body: JSON.stringify(changePasswordData)

    })

    .then(response => {

        if (!response.ok) {
            throw new Error("Change password API failed");
        }

        return response.json();

    })

    .then(data => {

        console.log("Change Password Response:", data);


        if (data === true) {

            alert("Password changed successfully!");

            window.location.href = "AdminLogin.jsp";

        }

        else {

            alert(
                "Current password is incorrect or username not found."
            );

        }

    })

    .catch(error => {

        console.log("Change Password Error:", error);

        alert("Unable to change password.");

    });

}