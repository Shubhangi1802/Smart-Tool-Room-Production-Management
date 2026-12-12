
"use strict";

var MACHINE_API_URL = "http://localhost:8082/machine";

// ==========================================
// COMMON MESSAGE HANDLER
// ==========================================
function showMachineMessage(message, type) {
    var messageBox = document.getElementById("machineMessage");

    if (messageBox) {
        messageBox.className = "alert alert-" + type;
        messageBox.textContent = message;
    } else {
        alert(message);
    }
}

// ==========================================
// COMMON API ERROR HANDLER
// ==========================================
function handleMachineError(error, action) {
    console.error(action + " Error:", error);
    alert(action + " failed. Please check the backend and browser console.");
}

// ==========================================
// 1. ADD MACHINE
// ==========================================
function addMachine() {

    var nameElement = document.getElementById("machineName");
    var typeElement = document.getElementById("machineType");
    var statusElement = document.getElementById("status");

    if (!nameElement || !typeElement || !statusElement) {
        alert("Machine form fields not found.");
        return;
    }

    var machine = {
        machineName: nameElement.value.trim(),
        machineType: typeElement.value.trim(),
        status: statusElement.value
    };

    if (!machine.machineName ||
        !machine.machineType ||
        !machine.status) {
        alert("Please fill all machine details.");
        return;
    }

    fetch(MACHINE_API_URL + "/add", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(machine)
    })
        .then(function (response) {
            if (!response.ok) {
                throw new Error("HTTP " + response.status);
            }
            return response.text();
        })
        .then(function (message) {
            alert(message);

            if (message.indexOf("Successfully") !== -1) {
                var form = document.getElementById("addMachineForm");
                if (form) {
                    form.reset();
                }
            }
        })
        .catch(function (error) {
            handleMachineError(error, "Add Machine");
        });
}

// ==========================================
// 2. VIEW ALL MACHINES
// ==========================================
function viewMachine() {

    var tableBody = document.getElementById("machineData");

    // Do not run on pages without the machine table
    if (!tableBody) {
        return;
    }

    fetch(MACHINE_API_URL + "/view")
        .then(function (response) {
            if (!response.ok) {
                throw new Error("HTTP " + response.status);
            }
            return response.json();
        })
        .then(function (data) {
            displayMachines(data);
        })
        .catch(function (error) {
            console.error("View Machine Error:", error);

            tableBody.innerHTML =
                '<tr><td colspan="5" class="text-center text-danger">' +
                'Unable to load machines. Check backend connection.' +
                '</td></tr>';
        });
}

// ==========================================
// 3. DISPLAY MACHINES IN TABLE
// ==========================================
function displayMachines(data) {

    var tableBody = document.getElementById("machineData");

    if (!tableBody) {
        return;
    }

    tableBody.innerHTML = "";

    if (!Array.isArray(data) || data.length === 0) {
        tableBody.innerHTML =
            '<tr><td colspan="5" class="text-center">' +
            'No machines found.' +
            '</td></tr>';
        return;
    }

    data.forEach(function (machine) {

        var row = document.createElement("tr");

        addTableCell(row, machine.machineId);
        addTableCell(row, machine.machineName);
        addTableCell(row, machine.machineType);
        addTableCell(row, machine.status);

        var actionCell = document.createElement("td");

        var editButton = document.createElement("button");
        editButton.type = "button";
        editButton.className = "btn btn-warning btn-sm me-2";
        editButton.textContent = "Edit";

        editButton.addEventListener("click", function () {
            editMachine(machine.machineId);
        });

        var deleteButton = document.createElement("button");
        deleteButton.type = "button";
        deleteButton.className = "btn btn-danger btn-sm";
        deleteButton.textContent = "Delete";

        deleteButton.addEventListener("click", function () {
            deleteMachine(machine.machineId);
        });

        actionCell.appendChild(editButton);
        actionCell.appendChild(deleteButton);
        row.appendChild(actionCell);

        tableBody.appendChild(row);
    });
}

// Helper: safely add a table cell
function addTableCell(row, value) {

    var cell = document.createElement("td");
    cell.textContent = value == null ? "" : value;
    row.appendChild(cell);
}

// ==========================================
// 4. OPEN UPDATE MACHINE PAGE
// ==========================================
function editMachine(id) {

    if (!id) {
        alert("Invalid Machine ID.");
        return;
    }

    window.location.href =
        "UpdateMachine.jsp?id=" + encodeURIComponent(id);
}

// ==========================================
// 5. LOAD MACHINE DETAILS ON UPDATE PAGE
// ==========================================
function loadMachineForUpdate() {

    var id = new URLSearchParams(window.location.search).get("id");

    if (!id || !/^\d+$/.test(id) || Number(id) <= 0) {
        showMachineMessage("Invalid Machine ID in URL.", "danger");
        return;
    }

    showMachineMessage("Loading machine details...", "info");

    fetch(MACHINE_API_URL + "/search/" + encodeURIComponent(id))
        .then(function (response) {

            if (!response.ok) {
                throw new Error("HTTP " + response.status);
            }

            return response.json();
        })
        .then(function (machine) {

            if (!machine || machine.machineId == null) {
                throw new Error("Machine not found.");
            }

            document.getElementById("machineId").value =
                machine.machineId;

            document.getElementById("machineName").value =
                machine.machineName || "";

            document.getElementById("machineType").value =
                machine.machineType || "";

            var statusElement = document.getElementById("status");
            var currentStatus = (machine.status || "").toLowerCase();

            // Match status with the dropdown values
            var statusValue = machine.status;

            if (currentStatus === "available") {
                statusValue = "AVAILABLE";
            } else if (
                currentStatus === "in_use" ||
                currentStatus === "in use"
            ) {
                statusValue = "IN_USE";
            } else if (currentStatus === "busy") {
                statusValue = "Busy";
            } else if (currentStatus === "maintenance") {
                statusValue = "Maintenance";
            }

            // If database contains a status not in the dropdown,
            // add it so the current status is not lost.
            var optionExists = Array.from(statusElement.options).some(
                function (option) {
                    return option.value === statusValue;
                }
            );

            if (!optionExists && statusValue) {
                var newOption = document.createElement("option");
                newOption.value = statusValue;
                newOption.textContent = statusValue;
                statusElement.appendChild(newOption);
            }

            statusElement.value = statusValue;

            showMachineMessage(
                "Machine details loaded successfully.",
                "success"
            );
        })
        .catch(function (error) {

            console.error("Load Machine Error:", error);

            showMachineMessage(
                "Unable to load machine details. Check /machine/search/" +
                id + " API.",
                "danger"
            );
        });
}

// ==========================================
// 6. UPDATE MACHINE
// ==========================================
function updateMachine(event) {

    if (event) {
        event.preventDefault();
    }

    var idElement = document.getElementById("machineId");
    var nameElement = document.getElementById("machineName");
    var typeElement = document.getElementById("machineType");
    var statusElement = document.getElementById("status");

    if (!idElement || !nameElement || !typeElement || !statusElement) {
        alert("Update form fields not found.");
        return;
    }

    var machine = {
        machineId: Number(idElement.value),
        machineName: nameElement.value.trim(),
        machineType: typeElement.value.trim(),
        status: statusElement.value
    };

    if (!machine.machineId ||
        !machine.machineName ||
        !machine.machineType ||
        !machine.status) {
        showMachineMessage("Please fill all required fields.", "warning");
        return;
    }

    var button = document.getElementById("updateMachineBtn");

    if (button) {
        button.disabled = true;
        button.textContent = "Updating...";
    }

    fetch(MACHINE_API_URL + "/update", {
        method: "PUT",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(machine)
    })
        .then(function (response) {

            if (!response.ok) {
                throw new Error("HTTP " + response.status);
            }

            return response.text();
        })
        .then(function (message) {

            alert(message);

            if (message.indexOf("Successfully") !== -1) {
                window.location.href = "ViewMachine.jsp";
            } else {
                showMachineMessage(message, "warning");
            }
        })
        .catch(function (error) {

            console.error("Update Machine Error:", error);

            showMachineMessage(
                "Machine update failed. Please check backend logs.",
                "danger"
            );
        })
        .finally(function () {

            if (button) {
                button.disabled = false;
                button.textContent = "✓ Update Machine";
            }
        });
}

// ==========================================
// 7. DELETE MACHINE
// ==========================================
function deleteMachine(id) {

    if (!id) {
        alert("Invalid Machine ID.");
        return;
    }

    if (!confirm("Are you sure you want to delete this machine?")) {
        return;
    }

    fetch(
        MACHINE_API_URL + "/delete/" + encodeURIComponent(id),
        {
            method: "DELETE"
        }
    )
        .then(function (response) {

            if (!response.ok) {
                throw new Error("HTTP " + response.status);
            }

            return response.text();
        })
        .then(function (message) {

            alert(message);

            if (message.indexOf("Successfully") !== -1) {
                viewMachine();
            }
        })
        .catch(function (error) {

            console.error("Delete Machine Error:", error);

            alert(
                "Unable to delete machine. It may be linked to a job order."
            );
        });
}

// ==========================================
// 8. SEARCH MACHINE BY ID
// ==========================================
function searchMachine() {

    var searchElement = document.getElementById("searchId");

    if (!searchElement || !searchElement.value.trim()) {
        alert("Please enter a Machine ID.");
        return;
    }

    var id = searchElement.value.trim();

    if (!/^\d+$/.test(id) || Number(id) <= 0) {
        alert("Please enter a valid Machine ID.");
        return;
    }

    fetch(MACHINE_API_URL + "/search/" + encodeURIComponent(id))
        .then(function (response) {

            if (!response.ok) {
                throw new Error("Machine not found. HTTP " + response.status);
            }

            return response.json();
        })
        .then(function (machine) {

            if (!machine || machine.machineId == null) {
                displayMachines([]);
                return;
            }

            displayMachines([machine]);
        })
        .catch(function (error) {

            console.error("Search Machine Error:", error);

            displayMachines([]);
            alert("Machine not found or search failed.");
        });
}

// ==========================================
// 9. TRACK MACHINE STATUS
// ==========================================
function trackStatus() {

    var statusElement = document.getElementById("machineStatus");

    if (!statusElement || !statusElement.value) {
        alert("Please select a machine status.");
        return;
    }

    var status = statusElement.value;

    fetch(MACHINE_API_URL + "/status/" + encodeURIComponent(status))
        .then(function (response) {

            if (!response.ok) {
                throw new Error("HTTP " + response.status);
            }

            return response.json();
        })
        .then(function (data) {
            displayMachines(data);
        })
        .catch(function (error) {

            console.error("Track Status Error:", error);

            alert("Unable to track machine status.");
        });
}

// ==========================================
// 10. RESET SEARCH AND STATUS FILTERS
// ==========================================
function resetMachineFilters() {

    var searchElement = document.getElementById("searchId");
    var statusElement = document.getElementById("machineStatus");

    if (searchElement) {
        searchElement.value = "";
    }

    if (statusElement) {
        statusElement.selectedIndex = 0;
    }

    viewMachine();
}

// ==========================================
// PAGE INITIALISATION
// ==========================================
document.addEventListener("DOMContentLoaded", function () {

    var updateForm = document.getElementById("updateMachineForm");
    var machineTable = document.getElementById("machineData");

    // Update page
    if (updateForm) {
        loadMachineForUpdate();

        updateForm.addEventListener("submit", function (event) {
            updateMachine(event);
        });
    }

    // View machines page
    if (machineTable) {
        viewMachine();
    }
});
