document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // TOTAL MACHINE COUNT
    // ==========================================

    fetch("http://localhost:8082/machine/count")

        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to load machine count");
            }

            return response.json();
        })

        .then(data => {

            console.log("Total Machines:", data);

            document.getElementById("totalMachines").innerHTML = data;

        })

        .catch(error => {

            console.log("Machine Count Error:", error);

            document.getElementById("totalMachines").innerHTML = "0";

        });


    // ==========================================
    // MACHINE DETAILS
    // ==========================================

    fetch("http://localhost:8082/machine/view")

        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to load machines");
            }

            return response.json();
        })

        .then(data => {

            console.log("Machine Report Data:", data);

            let table =
                document.getElementById("machineReportTable");

            table.innerHTML = "";


            if (!data || data.length === 0) {

                table.innerHTML = `
                    <tr>
                        <td colspan="4" class="text-center">
                            No Machine Data Found
                        </td>
                    </tr>
               ` ;

                return;
            }


            data.forEach(machine => {

                let statusClass = "";

                if (machine.status === "Available") {
                    statusClass = "bg-success text-white";
                }
                else if (machine.status === "Busy") {
                    statusClass = "bg-warning text-dark";
                }
                else if (machine.status === "Maintenance") {
                    statusClass = "bg-danger text-white";
                }
                else {
                    statusClass = "bg-secondary text-white";
                }


                table.innerHTML += `

                    <tr>

                        <td>
                            <span class="machine-id">
                                #${machine.machine_id}
                            </span>
                        </td>

                        <td>
                            <strong>${machine.machine_name}</strong>
                        </td>

                        <td>
                            ${machine.machine_type}
                        </td>

                        <td>

                            <span class="status-badge ${statusClass}">
                                ${machine.status}
                            </span>

                        </td>

                    </tr>

               ` ;

            });

        })

        .catch(error => {

            console.log("Machine Report Error:", error);

            document.getElementById("machineReportTable").innerHTML = `
                <tr>
                    <td colspan="4"
                        class="text-danger text-center">
                        Error loading machine data
                    </td>
                </tr>
            `;

        });

});