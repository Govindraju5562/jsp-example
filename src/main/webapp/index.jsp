
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IT Service Desk Portal</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f1f5f9;
    color: #1e293b;
}

header {
    background: #172554;
    color: white;
    padding: 22px 35px;
}

header h1 {
    margin: 0;
    font-size: 25px;
}

header p {
    margin-bottom: 0;
    color: #cbd5e1;
}

.container {
    max-width: 1200px;
    margin: 30px auto;
    padding: 0 20px;
}

.stats {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 18px;
}

.stat {
    background: white;
    padding: 22px;
    border-radius: 10px;
    box-shadow: 0 2px 8px #00000010;
}

.stat h3 {
    font-size: 14px;
    color: #64748b;
}

.stat p {
    font-size: 30px;
    font-weight: bold;
    margin: 10px 0 0;
}

.panel {
    background: white;
    margin-top: 25px;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 2px 8px #00000010;
}

h2 {
    margin-top: 0;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 16px;
}

input, select, textarea {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    margin-top: 7px;
    font-size: 14px;
}

textarea {
    resize: vertical;
    min-height: 75px;
}

label {
    font-weight: bold;
    font-size: 13px;
}

button {
    background: #2563eb;
    color: white;
    border: none;
    padding: 12px 20px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
}

button:hover {
    background: #1d4ed8;
}

.submit-btn {
    margin-top: 18px;
}

.controls {
    display: flex;
    gap: 12px;
    margin-bottom: 18px;
}

.controls input, .controls select {
    max-width: 260px;
}

.table-wrapper {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}

th, td {
    padding: 14px;
    border-bottom: 1px solid #e2e8f0;
    text-align: left;
    font-size: 13px;
}

th {
    background: #f8fafc;
    color: #475569;
}

.status {
    padding: 6px 9px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: bold;
}

.Open {
    background: #fee2e2;
    color: #b91c1c;
}

.In-Progress {
    background: #fef3c7;
    color: #92400e;
}

.Resolved {
    background: #dcfce7;
    color: #166534;
}

.delete-btn {
    background: #dc2626;
    padding: 7px 10px;
}

.status-select {
    min-width: 120px;
    padding: 7px;
    margin: 0;
}

#message {
    margin-top: 12px;
    color: #15803d;
    font-weight: bold;
}

@media(max-width: 700px) {
    .stats {
        grid-template-columns: repeat(2, 1fr);
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .controls {
        flex-direction: column;
    }

    .controls input, .controls select {
        max-width: none;
    }
}
</style>
</head>

<body>

<header>
    <h1>IT Service Desk</h1>
    <p>IT Support & Ticket Management Portal</p>
</header>

<div class="container">

    <div class="stats">
        <div class="stat">
            <h3>Total Tickets</h3>
            <p id="total">0</p>
        </div>

        <div class="stat">
            <h3>Open Tickets</h3>
            <p id="open">0</p>
        </div>

        <div class="stat">
            <h3>In Progress</h3>
            <p id="progress">0</p>
        </div>

        <div class="stat">
            <h3>Resolved</h3>
            <p id="resolved">0</p>
        </div>
    </div>

    <div class="panel">
        <h2>Create Support Ticket</h2>

        <form id="ticketForm">

            <div class="form-grid">

                <div>
                    <label>Employee Name</label>
                    <input id="employee" required
                    placeholder="Enter employee name">
                </div>

                <div>
                    <label>Email Address</label>
                    <input id="email" type="email"
                    required placeholder="Enter email">
                </div>

                <div>
                    <label>Issue Category</label>
                    <select id="category" required>
                        <option value="">Select category</option>
                        <option>Laptop Hardware</option>
                        <option>Software Issue</option>
                        <option>Network Issue</option>
                        <option>Email Issue</option>
                        <option>Printer Issue</option>
                        <option>Other</option>
                    </select>
                </div>

                <div>
                    <label>Priority</label>
                    <select id="priority" required>
                        <option value="Low">Low</option>
                        <option value="Medium">Medium</option>
                        <option value="High">High</option>
                        <option value="Critical">Critical</option>
                    </select>
                </div>

                <div>
                    <label>Assigned Engineer</label>
                    <input id="engineer" required
                    placeholder="Engineer name">
                </div>

                <div>
                    <label>Issue Description</label>
                    <input id="description" required
                    placeholder="Describe the issue">
                </div>

            </div>

            <button class="submit-btn" type="submit">
                Create Ticket
            </button>

            <p id="message" role="status"></p>

        </form>
    </div>

    <div class="panel">

        <h2>Support Tickets</h2>

        <div class="controls">
            <input type="search" id="search"
            placeholder="Search employee or ticket ID">

            <select id="filter">
                <option value="All">All Tickets</option>
                <option value="Open">Open</option>
                <option value="In Progress">In Progress</option>
                <option value="Resolved">Resolved</option>
            </select>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Ticket ID</th>
                        <th>Employee</th>
                        <th>Category</th>
                        <th>Priority</th>
                        <th>Engineer</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody id="ticketTable"></tbody>
            </table>
        </div>

    </div>

</div>

<script>

let tickets = JSON.parse(
    localStorage.getItem("itTickets") || "[]"
);

function saveTickets() {
    localStorage.setItem(
        "itTickets",
        JSON.stringify(tickets)
    );
}

function updateDashboard() {

    document.getElementById("total").textContent =
        tickets.length;

    document.getElementById("open").textContent =
        tickets.filter(t => t.status === "Open").length;

    document.getElementById("progress").textContent =
        tickets.filter(t => t.status === "In Progress").length;

    document.getElementById("resolved").textContent =
        tickets.filter(t => t.status === "Resolved").length;
}

function renderTickets() {

    const table = document.getElementById("ticketTable");
    table.replaceChildren();

    const search = document.getElementById("search")
        .value.toLowerCase();

    const filter = document.getElementById("filter").value;

    tickets.forEach((ticket, index) => {

        const matchesSearch =
            ticket.employee.toLowerCase().includes(search) ||
            ticket.id.toLowerCase().includes(search);

        const matchesFilter =
            filter === "All" || ticket.status === filter;

        if (!matchesSearch || !matchesFilter) return;

        const row = document.createElement("tr");

        [
            ticket.id,
            ticket.employee,
            ticket.category,
            ticket.priority,
            ticket.engineer
        ].forEach(value => {
            const cell = document.createElement("td");
            cell.textContent = value;
            row.appendChild(cell);
        });

        const statusCell = document.createElement("td");
        const statusSelect = document.createElement("select");

        statusSelect.className = "status-select";

        ["Open", "In Progress", "Resolved"].forEach(status => {
            const option = document.createElement("option");
            option.value = status;
            option.textContent = status;
            option.selected = ticket.status === status;
            statusSelect.appendChild(option);
        });

        statusSelect.addEventListener("change", () => {
            tickets[index].status = statusSelect.value;
            saveTickets();
            renderTickets();
        });

        statusCell.appendChild(statusSelect);
        row.appendChild(statusCell);

        const actionCell = document.createElement("td");
        const deleteButton = document.createElement("button");

        deleteButton.textContent = "Delete";
        deleteButton.className = "delete-btn";

        deleteButton.addEventListener("click", () => {
            if (confirm("Delete this ticket?")) {
                tickets.splice(index, 1);
                saveTickets();
                renderTickets();
            }
        });

        actionCell.appendChild(deleteButton);
        row.appendChild(actionCell);

        table.appendChild(row);
    });

    updateDashboard();
}

document.getElementById("ticketForm")
.addEventListener("submit", function(event) {

    event.preventDefault();

    const ticket = {
        id: "TKT-" + Date.now(),
        employee: document.getElementById("employee").value.trim(),
        email: document.getElementById("email").value.trim(),
        category: document.getElementById("category").value,
        priority: document.getElementById("priority").value,
        engineer: document.getElementById("engineer").value.trim(),
        description: document.getElementById("description").value.trim(),
        status: "Open"
    };

    tickets.unshift(ticket);

    saveTickets();

    document.getElementById("message").textContent =
        "Ticket created successfully!";

    this.reset();

    renderTickets();
});

document.getElementById("search")
.addEventListener("input", renderTickets);

document.getElementById("filter")
.addEventListener("change", renderTickets);

renderTickets();

</script>

</body>
</html>
