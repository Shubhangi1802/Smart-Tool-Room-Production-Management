document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // VIEW JOB ORDERS
    // ==========================================

    fetch("http://localhost:8082/joborder/view")

        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to load job orders");
            }

            return response.json();
        })

        .then(data => {

            console.log("Job Report Data:", data);

            // ==========================================
            // TOTAL JOB COUNT
            // ==========================================

            document.getElementById("totalJobs").innerHTML = data.length;


            // ==========================================
            // JOB TABLE
            // ==========================================

            let table =
                document.getElementById("jobReportTable");

            table.innerHTML = "";


            if (!data || data.length === 0) {

                table.innerHTML = `
                    <tr>
                        <td colspan="9" class="text-center">
                            No Job Orders Found
                        </td>
                    </tr>
               ` ;

                return;
            }


            data.forEach(job => {

                let statusClass = "";

                if (job.status === "Completed") {

                    statusClass = "bg-success text-white";

                }
                else if (job.status === "In Progress") {

                    statusClass = "bg-primary text-white";

                }
                else if (job.status === "Pending") {

                    statusClass = "bg-warning text-dark";

                }
                else if (job.status === "Assigned") {

                    statusClass = "bg-info text-dark";

                }
                else {

                    statusClass = "bg-secondary text-white";

                }


                table.innerHTML += `

                    <tr>

                        <td>
                            <span class="job-id">
                                #${job.job_id}
                            </span>
                        </td>

                        <td>
                            ${job.customer_id}
                        </td>

                        <td>
                            ${job.machine_id}
                        </td>

                        <td>
                            ${job.worker_id}
                        </td>

                        <td>
                            <strong>${job.job_name}</strong>
                        </td>

                        <td>
                            ${job.quantity}
                        </td>

                        <td>
                            ${job.design_file || "Not Uploaded"}
                        </td>

                        <td>
                            ${job.order_date || "-"}
                        </td>

                        <td>
                            <span class="status-badge ${statusClass}">
                                ${job.status}
                            </span>
                        </td>

                    </tr>

                `;

            });

        })

        .catch(error => {

            console.log("Job Report Error:", error);

            document.getElementById("totalJobs").innerHTML = "0";

            document.getElementById("jobReportTable").innerHTML = `
                <tr>
                    <td colspan="9" class="text-danger text-center">
                        Error loading job data
                    </td>
                </tr>
           ` ;

        });

});