
function addMaterial() {
    let materialName = document.getElementById("materialName").value.trim();
    let quantityInput = document.getElementById("quantity").value.trim();

    if (materialName === "") {
        alert("Please enter material name");
        return;
    }

    if (!/^[A-Za-z ]+$/.test(materialName)) {
        alert("Material name should contain only letters");
        return;
    }

    if (quantityInput === "") {
        alert("Please enter quantity");
        return;
    }

    let quantity = Number(quantityInput);

    if (!Number.isInteger(quantity) || quantity <= 0) {
        alert("Quantity must be a positive whole number");
        return;
    }

    let materialData = {
        materialName: materialName,
        quantity: quantity
    };

    fetch("http://localhost:8082/material/add", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(materialData)
    })
    .then(function(response) {
        return response.text().then(function(data) {
            if (!response.ok) {
                throw new Error(data || "HTTP Error: " + response.status);
            }
            return data;
        });
    })
    .then(function(data) {
        alert(data);

        document.getElementById("materialName").value = "";
        document.getElementById("quantity").value = "";
    })
    .catch(function(error) {
        console.error("Add Material Error:", error);
        alert("Failed to add material: " + error.message);
    });
}


function viewMaterials() {

    fetch("http://localhost:8082/material/all")
        .then(response => response.json())
        .then(data => {

            console.log("Materials:", data);

            let rows = "";

            data.forEach(material => {

				rows += `
				    <tr>

				        <td>${material.materialId}</td>

				        <td>${material.materialName}</td>

				        <td>
				            <span class="stock-badge">
				                ${material.quantity}
				            </span>
				        </td>

				        <td>

				            <button type="button"
				                    class="btn btn-warning btn-sm"
				                    onclick="editMaterial(${material.materialId}, '${material.materialName}', ${material.quantity})">
				                Edit
				            </button>

				            <button type="button"
				                    class="btn btn-danger btn-sm"
				                    onclick="deleteMaterial(${material.materialId})">
				                Delete
				            </button>

				        </td>

				    </tr>
               ` ;

            });

            document.getElementById("materialTableBody").innerHTML = rows;

        })
        .catch(error => {

            console.error("View Material Error:", error);

            alert("Failed to load materials");

        });
}

function editMaterial(materialId) {

    window.location.href =
        "UpdateMaterial.jsp?id=" + materialId;
}

function updateMaterial() {

    let materialId = document.getElementById("materialId").value;
    let materialName = document.getElementById("updateMaterialName").value.trim();
    let quantity = document.getElementById("updateQuantity").value.trim();

    // Validation
    if (materialName === "") {
        alert("Please enter material name");
        return;
    }

    if (!/^[A-Za-z ]+$/.test(materialName)) {
        alert("Material name should contain only letters");
        return;
    }

    if (quantity === "") {
        alert("Please enter quantity");
        return;
    }

    quantity = parseInt(quantity);

    if (quantity <= 0) {
        alert("Quantity must be greater than 0");
        return;
    }


    let materialData = {
        materialId: parseInt(materialId),
        materialName: materialName,
        quantity: quantity
    };


    fetch("http://localhost:8082/material/update", {

        method: "PUT",

        headers: {
            "Content-Type": "application/json"
        },

        body: JSON.stringify(materialData)

    })
    .then(response => response.text())
    .then(data => {

        alert(data);

        window.location.href = "MaterialList.jsp";

    })
    .catch(error => {

        console.error("Update Material Error:", error);

        alert("Failed to update material");

    });
}

function deleteMaterial(materialId) {

    if (!confirm("Are you sure you want to delete this material?")) {
        return;
    }

    fetch("http://localhost:8082/material/delete/" + materialId, {

        method: "DELETE"

    })
    .then(response => response.text())
    .then(data => {

        alert(data);

        viewMaterials();

    })
    .catch(error => {

        console.error("Delete Material Error:", error);

        alert("Failed to delete material");

    });
}

function allocateMaterial() {

    let jobId =
        document.getElementById("jobId").value;

    let materialId =
        document.getElementById("allocateMaterialId").value;

    let quantityUsed =
        document.getElementById("quantityUsed").value;


    // Validation

    if (jobId === "") {
        alert("Please enter Job ID");
        return;
    }

    if (materialId === "") {
        alert("Please enter Material ID");
        return;
    }

    if (quantityUsed === "") {
        alert("Please enter quantity used");
        return;
    }


    jobId = parseInt(jobId);
    materialId = parseInt(materialId);
    quantityUsed = parseInt(quantityUsed);


    if (jobId <= 0) {
        alert("Job ID must be greater than 0");
        return;
    }

    if (materialId <= 0) {
        alert("Material ID must be greater than 0");
        return;
    }

    if (quantityUsed <= 0) {
        alert("Quantity must be greater than 0");
        return;
    }


    fetch(
        "http://localhost:8082/material/allocate?jobId="
        + jobId
        + "&materialId="
        + materialId
        + "&quantityUsed="
        + quantityUsed,
        {
            method: "POST"
        }
    )
    .then(response => response.text())
    .then(data => {

        alert(data);

        if (data === "Material allocated to job successfully") {

            document.getElementById("jobId").value = "";
            document.getElementById("allocateMaterialId").value = "";
            document.getElementById("quantityUsed").value = "";

        }

    })
    .catch(error => {

        console.error("Allocate Material Error:", error);

        alert("Failed to allocate material");

    });
}

function viewMaterialConsumption() {

    fetch("http://localhost:8082/material/consumption")

        .then(response => {

            console.log("Response Status:", response.status);

            if (!response.ok) {
                throw new Error("HTTP Error: " + response.status);
            }

            return response.json();
        })

        .then(data => {

            console.log("Consumption Data:", data);

            let rows = "";

            if (data.length === 0) {

                rows = `
                    <tr>
                        <td colspan="3" class="empty-message">
                            No material consumption records found.
                        </td>
                    </tr>
               ` ;

            } else {

                data.forEach(record => {

                    rows += `
                        <tr>

                            <td>${record.job_id}</td>

                            <td>${record.material_id}</td>

                            <td>
                                <span class="quantity-badge">
                                    ${record.quantity_used}
                                </span>
                            </td>

                        </tr>
                   ` ;

                });

            }

            document.getElementById("consumptionTableBody").innerHTML = rows;

        })

        .catch(error => {

            console.error("Consumption Error:", error);

            alert("Failed to load material consumption");

        });
}