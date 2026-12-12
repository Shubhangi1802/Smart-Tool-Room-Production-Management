document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // 1. TOTAL WORKER COUNT
    // ==========================================

    fetch("http://localhost:8082/worker/count")

        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to load worker count");
            }

            return response.json();
        })

        .then(data => {

            console.log("Total Workers:", data);

            document.getElementById("totalWorkers").innerHTML = data;

        })

        .catch(error => {

            console.log("Worker Count Error:", error);

            document.getElementById("totalWorkers").innerHTML = "0";

        });


    // ==========================================
    // 2. VIEW WORKERS
    // ==========================================

    fetch("http://localhost:8082/worker/view")

        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to load workers");
            }

            return response.json();
        })

        .then(data => {

            console.log("Worker Report Data:", data);

            let table = document.getElementById("workerReportTable");

            table.innerHTML = "";

            if (!data || data.length === 0) {

                table.innerHTML = `
                    <tr>
                        <td colspan="5" class="text-center">
                            No Worker Data Found
                        </td>
                    </tr>
               ` ;

                return;
            }


            data.forEach(worker => {

                let row = `
                    <tr>

                        <td>
                            <strong>#${worker.worker_id}</strong>
                        </td>

                        <td>
                            ${worker.name}
                        </td>

                        <td>
                            ${worker.mobile}
                        </td>

                        <td>
                            ${worker.email}
                        </td>

                        <td>
                            <span class="skill-badge">
                                ${worker.skill}
                            </span>
                        </td>

                    </tr>
               ` ;

                table.innerHTML += row;

            });

        })

        .catch(error => {

            console.log("Worker Report Error:", error);

            document.getElementById("workerReportTable").innerHTML = `
                <tr>
                    <td colspan="5" class="text-danger text-center">
                        Error loading worker data
                    </td>
                </tr>
           ` ;

        });

});