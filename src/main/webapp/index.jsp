
<!DOCTYPE html>
<html>
<head>
    <title>Employee Management System</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 900px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #1d4ed8;
        }

        .form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        input, select {
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            width: 100%;
            box-sizing: border-box;
        }

        button {
            padding: 12px;
            border: none;
            border-radius: 6px;
            background: #2563eb;
            color: white;
            cursor: pointer;
        }

        button:hover {
            background: #1e40af;
        }

        .add-btn {
            grid-column: span 2;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #2563eb;
            color: white;
        }

        .delete-btn {
            background: #dc2626;
        }

        #message {
            color: green;
            margin-top: 15px;
        }

        @media(max-width: 600px) {
            .form {
                grid-template-columns: 1fr;
            }

            .add-btn {
                grid-column: span 1;
            }

            body {
                padding: 10px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Employee Management System</h1>

    <h3>Add New Employee</h3>

    <form id="employeeForm" class="form">

        <input type="text" id="empName"
               placeholder="Employee Name" required>

        <input type="email" id="empEmail"
               placeholder="Email Address" required>

        <input type="text" id="empId"
               placeholder="Employee ID" required>

        <select id="department" required>
            <option value="">Select Department</option>
            <option>IT</option>
            <option>HR</option>
            <option>Finance</option>
            <option>Development</option>
            <option>Networking</option>
        </select>

        <input type="number" id="salary"
               placeholder="Monthly Salary" min="1" required>

        <button type="submit" class="add-btn">
            Add Employee
        </button>

    </form>

    <p id="message"></p>

    <h3>Employee Records</h3>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Department</th>
                <th>Salary</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody id="employeeTable"></tbody>
    </table>

</div>

<script>

    let employees = [];

    document.getElementById("employeeForm")
        .addEventListener("submit", function(event) {

        event.preventDefault();

        const id = document.getElementById("empId").value;
        const name = document.getElementById("empName").value;
        const email = document.getElementById("empEmail").value;
        const department = document.getElementById("department").value;
        const salary = document.getElementById("salary").value;

        if (employees.some(emp => emp.id === id)) {
            document.getElementById("message").textContent =
                "Employee ID already exists!";
            return;
        }

        employees.push({
            id, name, email, department, salary
        });

        displayEmployees();

        document.getElementById("message").textContent =
            "Employee added successfully!";

        this.reset();
    });

    function displayEmployees() {

        const table = document.getElementById("employeeTable");

        table.innerHTML = "";

        employees.forEach((emp, index) => {

            const row = document.createElement("tr");

            [emp.id, emp.name, emp.email,
             emp.department, emp.salary].forEach(value => {

                const cell = document.createElement("td");
                cell.textContent = value;
                row.appendChild(cell);
            });

            const actionCell = document.createElement("td");
            const deleteButton = document.createElement("button");

            deleteButton.textContent = "Delete";
            deleteButton.className = "delete-btn";

            deleteButton.onclick = function() {
                employees.splice(index, 1);
                displayEmployees();
            };

            actionCell.appendChild(deleteButton);
            row.appendChild(actionCell);

            table.appendChild(row);
        });
    }

</script>

</body>
</html>
