
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Employee Management System</title>

<style>
* { box-sizing: border-box; }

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

header h2 { margin: 0; }

.container {
    max-width: 1100px;
    margin: 30px auto;
    padding: 15px;
}

.dashboard {
    display: flex;
    gap: 20px;
    margin-bottom: 25px;
}

.card {
    background: white;
    padding: 22px;
    border-radius: 10px;
    flex: 1;
    box-shadow: 0 2px 8px #ddd;
}

.card h3 { color: #64748b; }

.card h1 { color: #2563eb; }

.panel {
    background: white;
    padding: 25px;
    border-radius: 10px;
    margin-bottom: 25px;
}

input {
    padding: 12px;
    margin: 6px 4px;
    border: 1px solid #cbd5e1;
    border-radius: 5px;
}

button {
    padding: 11px 16px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    color: white;
    background: #2563eb;
}

.delete { background: #dc2626; }
.edit { background: #059669; }

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th, td {
    padding: 13px;
    text-align: left;
    border-bottom: 1px solid #ddd;
}

th { background: #e2e8f0; }

@media(max-width: 650px) {
    .dashboard { flex-direction: column; }
    .panel { overflow-x: auto; }
}
</style>
</head>

<body>

<header>
    <h2>Employee Management System</h2>
    <p>Manage your team in one place</p>
</header>

<div class="container">

<div class="dashboard">
    <div class="card">
        <h3>Total Employees</h3>
        <h1 id="total">0</h1>
    </div>

    <div class="card">
        <h3>Application Status</h3>
        <h1 style="color:green">Active</h1>
    </div>
</div>

<div class="panel">
    <h2 id="formTitle">Add New Employee</h2>

    <input type="hidden" id="editId">

    <input id="name" placeholder="Employee Name">
    <input id="department" placeholder="Department">
    <input id="email" type="email" placeholder="Email Address">

    <button onclick="saveEmployee()">Save Employee</button>
    <button onclick="clearForm()" style="background:#64748b">
        Clear
    </button>
</div>

<div class="panel">
    <h2>Employee Records</h2>

    <input id="search" placeholder="Search employee..."
           oninput="displayEmployees()">

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Department</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody id="employeeList"></tbody>
    </table>
</div>

</div>

<script>
let employees = JSON.parse(
    localStorage.getItem("employees") || "[]"
);

function saveEmployee() {
    let id = document.getElementById("editId").value;
    let name = document.getElementById("name").value.trim();
    let dept = document.getElementById("department").value.trim();
    let email = document.getElementById("email").value.trim();

    if (!name || !dept || !email) {
        alert("Please fill all fields!");
        return;
    }

    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        alert("Enter a valid email address!");
        return;
    }

    if (id) {
        let employee = employees.find(e => e.id === Number(id));
        employee.name = name;
        employee.dept = dept;
        employee.email = email;
    } else {
        employees.push({
            id: Date.now(),
            name,
            dept,
            email
        });
    }

    localStorage.setItem("employees", JSON.stringify(employees));
    clearForm();
    displayEmployees();
}

function displayEmployees() {
    let search = document.getElementById("search").value.toLowerCase();

    let filtered = employees.filter(e =>
        (e.name + e.dept + e.email).toLowerCase().includes(search)
    );

    document.getElementById("total").innerText = employees.length;

    document.getElementById("employeeList").innerHTML =
        filtered.map(e => `
        <tr>
            <td>${e.id}</td>
            <td>${escapeHTML(e.name)}</td>
            <td>${escapeHTML(e.dept)}</td>
            <td>${escapeHTML(e.email)}</td>
            <td>
                <button class="edit" onclick="editEmployee(${e.id})">
                    Edit
                </button>
                <button class="delete" onclick="deleteEmployee(${e.id})">
                    Delete
                </button>
            </td>
        </tr>
        `).join("") || '<tr><td colspan="5">No employees found</td></tr>';
}

function escapeHTML(value) {
    return value.replace(/[&<>"']/g, c => ({
        "&": "&amp;", "<": "&lt;", ">": "&gt;",
        '"': "&quot;", "'": "&#39;"
    })[c]);
}

function editEmployee(id) {
    let e = employees.find(emp => emp.id === id);

    document.getElementById("editId").value = e.id;
    document.getElementById("name").value = e.name;
    document.getElementById("department").value = e.dept;
    document.getElementById("email").value = e.email;

    document.getElementById("formTitle").innerText = "Edit Employee";
}

function deleteEmployee(id) {
    if (confirm("Are you sure you want to delete this employee?")) {
        employees = employees.filter(e => e.id !== id);
        localStorage.setItem("employees", JSON.stringify(employees));
        displayEmployees();
    }
}

function clearForm() {
    document.getElementById("editId").value = "";
    document.getElementById("name").value = "";
    document.getElementById("department").value = "";
    document.getElementById("email").value = "";
    document.getElementById("formTitle").innerText = "Add New Employee";
}

displayEmployees();
</script>

</body>
</html>
