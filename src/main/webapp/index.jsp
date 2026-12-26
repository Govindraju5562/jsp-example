
<!DOCTYPE html>
<html>
<head>
    <title>My DevOps Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f7;
            text-align: center;
            padding: 50px;
        }
        .container {
            background: white;
            max-width: 600px;
            margin: auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px #ccc;
        }
        h1 {
            color: #2563eb;
        }
        .status {
            color: green;
            font-weight: bold;
        }
        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Welcome to Govindaraju N DevOps Dashboard</h1>
    <p>Your application is running successfully on Tomcat!</p>

    <h2>Deployment Status</h2>
    <p class="status">● SUCCESSFUL</p>

    <hr>

    <p><b>Build Tool:</b> Maven</p>
    <p><b>CI/CD Tool:</b> Jenkins</p>
    <p><b>Application Server:</b> Apache Tomcat</p>

    <button onclick="showMessage()">Check Deployment</button>

    <p id="result"></p>
</div>

<script>
function showMessage() {
    document.getElementById("result").innerHTML =
        "Application is working perfectly!";
}
</script>

</body>
</html>
