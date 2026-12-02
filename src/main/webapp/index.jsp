
<!DOCTYPE html>
<html>
<head>
    <title>Student Registration Portal</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf0f6;
            margin: 0;
            padding: 40px 15px;
        }

        .container {
            background: white;
            max-width: 450px;
            margin: auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.12);
        }

        h1 {
            text-align: center;
            color: #1d4ed8;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 12px;
            margin-top: 7px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        button {
            width: 100%;
            padding: 13px;
            margin-top: 25px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background: #1e40af;
        }

        #message {
            text-align: center;
            color: green;
            margin-top: 20px;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Student Registration</h1>

    <form id="registrationForm">

        <label>Student Name</label>
        <input type="text" id="name"
               placeholder="Enter your name" required>

        <label>Email Address</label>
        <input type="email" id="email"
               placeholder="Enter your email" required>

        <label>Phone Number</label>
        <input type="tel" id="phone"
               placeholder="Enter phone number"
               pattern="[0-9]{10}" required>

        <label>Select Course</label>
        <select id="course" required>
            <option value="">Choose a course</option>
            <option>AWS DevOps</option>
            <option>Java Development</option>
            <option>Python Development</option>
            <option>Cloud Computing</option>
        </select>

        <button type="submit">Register Now</button>

    </form>

    <div id="message"></div>

</div>

<script>
    document.getElementById("registrationForm")
        .addEventListener("submit", function(event) {

            event.preventDefault();

            let name = document.getElementById("name").value;
            let course = document.getElementById("course").value;

            document.getElementById("message").innerHTML =
                "Registration Successful! Welcome, " +
                name + ". Your course is " + course + ".";

            this.reset();
        });
</script>

</body>
</html>
