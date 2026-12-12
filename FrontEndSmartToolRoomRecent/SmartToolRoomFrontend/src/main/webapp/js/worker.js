/* Worker Management - compatible with older Eclipse JavaScript validators */
var WORKER_API = "http://localhost:8082/worker";
var allWorkers = [];
var workerModal = null;
var skillModal = null;

document.addEventListener("DOMContentLoaded", function () {
    workerModal = new bootstrap.Modal(document.getElementById("workerModal"));
    skillModal = new bootstrap.Modal(document.getElementById("skillModal"));
    document.getElementById("workerName").addEventListener("input", generateCredentials);
    document.getElementById("workerMobile").addEventListener("input", generateCredentials);
    loadWorkers();
});

function workerIdOf(worker) {
    if (worker.worker_id !== undefined && worker.worker_id !== null) return worker.worker_id;
    if (worker.workerId !== undefined && worker.workerId !== null) return worker.workerId;
    if (worker.workerID !== undefined && worker.workerID !== null) return worker.workerID;
    return "";
}

function escapeHTML(value) {
    if (value === undefined || value === null) value = "";
    return String(value).replace(/[&<>"']/g, function (ch) {
        var map = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" };
        return map[ch];
    });
}

function showMessage(message, isError) {
    var box = document.getElementById("messageBox");
    box.textContent = message;
    box.className = "message-box" + (isError ? " error" : "");
    box.hidden = false;
}

function readResponse(response) {
    return response.text().then(function (body) {
        if (!response.ok) {
            throw new Error("HTTP " + response.status + ": " + (body || response.statusText));
        }
        return body;
    });
}

function loadWorkers() {
    var tbody = document.getElementById("workerData");
    tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4">Loading workers...</td></tr>';

    fetch(WORKER_API + "/view", {
        method: "GET",
        headers: { "Accept": "application/json" }
    }).then(function (response) {
        return readResponse(response);
    }).then(function (body) {
        var data;
        try {
            data = JSON.parse(body);
        } catch (error) {
            throw new Error("The /worker/view API did not return valid JSON: " + body);
        }

        if (!Array.isArray(data)) {
            throw new Error("Expected a JSON array from /worker/view.");
        }

        allWorkers = data;
        filterWorkers();
        console.log("Workers loaded:", allWorkers.length);
    }).catch(function (error) {
        console.error("Worker loading failed:", error);
        tbody.innerHTML = '<tr><td colspan="6" class="text-center text-danger py-4">Workers could not be loaded. Check Console (F12).</td></tr>';
        showMessage(error.message + " — Check backend port 8082 and CORS configuration.", true);
    });
}

function filterWorkers() {
    var query = document.getElementById("workerSearch").value.trim().toLowerCase();
    var filtered = allWorkers.filter(function (worker) {
        var searchable = [
            workerIdOf(worker), worker.name, worker.mobile, worker.email, worker.skill
        ].join(" ").toLowerCase();
        return searchable.indexOf(query) !== -1;
    });

    document.getElementById("totalWorkers").textContent = allWorkers.length;

    var skills = {};
    allWorkers.forEach(function (worker) {
        var label = String(worker.skill || "").trim();
        if (!label) return;
        var key = label.toLowerCase();
        if (!skills[key]) skills[key] = { name: label, count: 0 };
        skills[key].count++;
    });

    document.getElementById("differentSkills").textContent = Object.keys(skills).length;
    document.getElementById("displayedWorkers").textContent =
        filtered.length + (filtered.length === 1 ? " worker" : " workers");

    renderSkillAnalysis(skills);
    renderWorkers(filtered);
}

function renderSkillAnalysis(skills) {
    var container = document.getElementById("skillAnalysis");
    var entries = Object.keys(skills).map(function (key) { return skills[key]; });

    if (!entries.length) {
        container.innerHTML = '<p class="empty-state">No skill information available.</p>';
        return;
    }

    var maxCount = Math.max.apply(null, entries.map(function (item) { return item.count; }));
    container.innerHTML = entries.map(function (item) {
        var percent = Math.max(4, item.count / maxCount * 100);
        return '<div class="skill-row">' +
            '<div class="skill-row-heading">' +
            '<span>' + escapeHTML(item.name) + '</span>' +
            '<span class="skill-count">' + item.count + ' ' +
            (item.count === 1 ? 'worker' : 'workers') + '</span>' +
            '</div>' +
            '<div class="skill-track"><div class="skill-fill" style="width:' +
            percent + '%"></div></div></div>';
    }).join("");
}

function renderWorkers(workers) {
    var tbody = document.getElementById("workerData");
    if (!workers.length) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4">No workers found.</td></tr>';
        return;
    }

    tbody.innerHTML = workers.map(function (worker) {
        var id = Number(workerIdOf(worker));
        if (!isFinite(id)) return "";
        return '<tr>' +
            '<td><span class="worker-id">#' + escapeHTML(id) + '</span></td>' +
            '<td><span class="worker-name">' + escapeHTML(worker.name) + '</span></td>' +
            '<td>' + escapeHTML(worker.mobile) + '</td>' +
            '<td>' + escapeHTML(worker.email) + '</td>' +
            '<td><span class="skill-pill">' + escapeHTML(worker.skill || "Not assigned") + '</span></td>' +
            '<td class="action-cell">' +
            '<button class="btn btn-sm btn-outline-purple" onclick="editWorker(' + id + ')"><i class="bi bi-pencil"></i> Edit</button> ' +
            '<button class="btn btn-sm btn-outline-danger" onclick="deleteWorker(' + id + ')"><i class="bi bi-trash"></i> Delete</button> ' +
            '<button class="btn btn-sm btn-warning" onclick="openSkillForm(' + id + ')"><i class="bi bi-wrench"></i> Skill</button>' +
            '</td></tr>';
    }).join("");
}

function clearSearch() {
    document.getElementById("workerSearch").value = "";
    filterWorkers();
}

function openAddForm() {
    document.getElementById("workerForm").reset();
    document.getElementById("workerId").value = "";
    document.getElementById("workerModalTitle").textContent = "Add New Worker";
    document.getElementById("saveWorkerButton").textContent = "Save Worker";
    document.getElementById("credentialsFields").hidden = false;
    document.getElementById("workerUsername").value = "";
    document.getElementById("workerPassword").value = "";
    workerModal.show();
}

function generateCredentials() {
    if (document.getElementById("workerId").value) return;

    var name = document.getElementById("workerName").value.trim();
    var mobile = document.getElementById("workerMobile").value.trim();
    var username = name.toLowerCase().replace(/\s+/g, ".").replace(/[^a-z0-9.]/g, "");

    if (mobile.length >= 4) username += mobile.substring(0, 4);
    document.getElementById("workerUsername").value = username;
    document.getElementById("workerPassword").value =
        /^\d{10}$/.test(mobile) ? "Worker@" + mobile.substring(6, 10) : "";
}

function validateWorker(name, mobile, email, skill) {
    if (!/^[A-Za-z ]+$/.test(name)) {
        alert("Enter a valid worker name using English letters and spaces.");
        return false;
    }
    if (!/^\d{10}$/.test(mobile)) {
        alert("Mobile number must contain exactly 10 digits.");
        return false;
    }
    if (!/^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$/.test(email)) {
        alert("Enter a valid email address.");
        return false;
    }
    if (!skill) {
        alert("Worker skill is required.");
        return false;
    }
    return true;
}

function saveWorker(event) {
    event.preventDefault();

    var id = document.getElementById("workerId").value;
    var name = document.getElementById("workerName").value.trim();
    var mobile = document.getElementById("workerMobile").value.trim();
    var email = document.getElementById("workerEmail").value.trim();
    var skill = document.getElementById("workerSkill").value.trim();

    if (!validateWorker(name, mobile, email, skill)) return;

    var worker = { name: name, mobile: mobile, email: email, skill: skill };
    var url = WORKER_API + "/add";
    var method = "POST";

    if (id) {
        worker.worker_id = Number(id);
        url = WORKER_API + "/edit";
        method = "PUT";
    } else {
        generateCredentials();
        worker.username = document.getElementById("workerUsername").value;
        worker.password = document.getElementById("workerPassword").value;
        if (!worker.username || !worker.password) {
            alert("Enter a valid name and 10-digit mobile number.");
            return;
        }
    }

    var button = document.getElementById("saveWorkerButton");
    button.disabled = true;
    button.textContent = "Please wait...";

    fetch(url, {
        method: method,
        headers: { "Content-Type": "application/json", "Accept": "text/plain" },
        body: JSON.stringify(worker)
    }).then(function (response) {
        return readResponse(response);
    }).then(function (message) {
        alert(message);
        if (/successfully/i.test(message)) {
            workerModal.hide();
            document.getElementById("workerForm").reset();
            loadWorkers();
        } else {
            showMessage(message, true);
        }
    }).catch(function (error) {
        console.error("Save worker failed:", error);
        showMessage(error.message, true);
    }).then(function () {
        button.disabled = false;
        button.textContent = id ? "Update Worker" : "Save Worker";
    });
}

function editWorker(id) {
    fetch(WORKER_API + "/" + encodeURIComponent(id)).then(function (response) {
        return readResponse(response);
    }).then(function (body) {
        var worker = JSON.parse(body);
        document.getElementById("workerId").value = workerIdOf(worker);
        document.getElementById("workerName").value = worker.name || "";
        document.getElementById("workerMobile").value = worker.mobile || "";
        document.getElementById("workerEmail").value = worker.email || "";
        document.getElementById("workerSkill").value = worker.skill || "";
        document.getElementById("workerModalTitle").textContent = "Edit Worker";
        document.getElementById("saveWorkerButton").textContent = "Update Worker";
        document.getElementById("credentialsFields").hidden = true;
        workerModal.show();
    }).catch(function (error) {
        console.error("Edit worker failed:", error);
        showMessage(error.message, true);
    });
}

function deleteWorker(id) {
    if (!confirm("Are you sure you want to delete worker #" + id + "?")) return;

    fetch(WORKER_API + "/delete/" + encodeURIComponent(id), {
        method: "DELETE",
        headers: { "Accept": "text/plain" }
    }).then(function (response) {
        return readResponse(response);
    }).then(function (message) {
        alert(message);
        if (/deleted successfully/i.test(message)) loadWorkers();
        else showMessage(message, true);
    }).catch(function (error) {
        console.error("Delete worker failed:", error);
        showMessage(error.message, true);
    });
}

function openSkillForm(id) {
    var worker = null;
    for (var i = 0; i < allWorkers.length; i++) {
        if (String(workerIdOf(allWorkers[i])) === String(id)) {
            worker = allWorkers[i];
            break;
        }
    }
    document.getElementById("skillWorkerId").value = id;
    document.getElementById("newSkill").value = worker ? (worker.skill || "") : "";
    skillModal.show();
}

function saveSkill(event) {
    event.preventDefault();

    var id = document.getElementById("skillWorkerId").value;
    var skill = document.getElementById("newSkill").value.trim();
    if (!skill) {
        alert("Enter worker skill.");
        return;
    }

    fetch(WORKER_API + "/assignSkill/" + encodeURIComponent(id), {
        method: "PUT",
        headers: { "Content-Type": "application/json", "Accept": "text/plain" },
        body: JSON.stringify({ skill: skill })
    }).then(function (response) {
        return readResponse(response);
    }).then(function (message) {
        alert(message);
        if (/successfully/i.test(message)) {
            skillModal.hide();
            loadWorkers();
        } else {
            showMessage(message, true);
        }
    }).catch(function (error) {
        console.error("Assign skill failed:", error);
        showMessage(error.message, true);
    });
}
