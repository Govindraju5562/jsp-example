
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>CloudWatch Infrastructure Monitor</title>

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #0f172a;
    color: #e2e8f0;
}

header {
    background: #1e293b;
    padding: 22px 30px;
    border-bottom: 1px solid #334155;
}

header h1 { margin: 0; color: #38bdf8; }
header p { color: #94a3b8; margin-bottom: 0; }

.container {
    max-width: 1200px;
    margin: auto;
    padding: 25px;
}

.status-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #1e293b;
    padding: 18px;
    border-radius: 10px;
    margin-bottom: 22px;
}

.online { color: #4ade80; font-weight: bold; }

.grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 18px;
}

.card {
    background: #1e293b;
    padding: 22px;
    border-radius: 12px;
    border: 1px solid #334155;
}

.card h3 {
    color: #94a3b8;
    font-size: 15px;
}

.value {
    font-size: 32px;
    font-weight: bold;
    margin: 15px 0;
}

.bar {
    height: 10px;
    background: #334155;
    border-radius: 10px;
    overflow: hidden;
}

.fill {
    height: 100%;
    border-radius: 10px;
    transition: width .4s;
}

.cpu { background: #38bdf8; }
.memory { background: #a78bfa; }
.disk { background: #4ade80; }

.panel {
    background: #1e293b;
    padding: 22px;
    border-radius: 12px;
    margin-top: 22px;
    border: 1px solid #334155;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #334155;
}

th { color: #38bdf8; }

button {
    background: #0284c7;
    color: white;
    border: none;
    padding: 11px 18px;
    border-radius: 6px;
    cursor: pointer;
}

button:hover { background: #0369a1; }

footer {
    text-align: center;
    padding: 25px;
    color: #64748b;
}

@media(max-width: 700px) {
    .grid { grid-template-columns: 1fr; }
    .status-bar { flex-direction: column; gap: 12px; }
    .container { padding: 15px; }
    .panel { overflow-x: auto; }
}
</style>
</head>

<body>

<header>
    <h1>Cloud Infrastructure Monitor</h1>
    <p>DevOps Server Monitoring Dashboard</p>
</header>

<div class="container">

    <div class="status-bar">
        <div>
            <strong>Infrastructure Status</strong>
            <p class="online">● All Systems Operational</p>
        </div>

        <button onclick="refreshMetrics()">
            Refresh Metrics
        </button>
    </div>

    <div class="grid">

        <div class="card">
            <h3>CPU UTILIZATION</h3>
            <div class="value" id="cpuValue">35%</div>
            <div class="bar">
                <div class="fill cpu" id="cpuBar"
                     style="width:35%"></div>
            </div>
        </div>

        <div class="card">
            <h3>MEMORY UTILIZATION</h3>
            <div class="value" id="memoryValue">62%</div>
            <div class="bar">
                <div class="fill memory" id="memoryBar"
                     style="width:62%"></div>
            </div>
        </div>

        <div class="card">
            <h3>DISK UTILIZATION</h3>
            <div class="value" id="diskValue">48%</div>
            <div class="bar">
                <div class="fill disk" id="diskBar"
                     style="width:48%"></div>
            </div>
        </div>

    </div>

    <div class="panel">
        <h2>Server Information</h2>

        <table>
            <thead>
                <tr>
                    <th>Server</th>
                    <th>IP Address</th>
                    <th>Environment</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td>Web Server 01</td>
                    <td>10.0.1.10</td>
                    <td>Production</td>
                    <td class="online">Running</td>
                </tr>

                <tr>
                    <td>Application Server 01</td>
                    <td>10.0.1.20</td>
                    <td>Production</td>
                    <td class="online">Running</td>
                </tr>

                <tr>
                    <td>Database Server 01</td>
                    <td>10.0.1.30</td>
                    <td>Production</td>
                    <td class="online">Running</td>
                </tr>

            </tbody>
        </table>
    </div>

    <div class="panel">
        <h2>Monitoring Activity</h2>
        <p id="activity">
            All servers are operating normally.
        </p>
        <p>Last updated: <span id="lastUpdated">Not refreshed</span></p>
    </div>

</div>

<footer>
    Cloud Infrastructure Monitor | DevOps Practice Project
</footer>

<script>

function refreshMetrics() {

    const cpu = Math.floor(Math.random() * 70) + 15;
    const memory = Math.floor(Math.random() * 70) + 20;
    const disk = Math.floor(Math.random() * 60) + 20;

    document.getElementById("cpuValue").textContent = cpu + "%";
    document.getElementById("memoryValue").textContent = memory + "%";
    document.getElementById("diskValue").textContent = disk + "%";

    document.getElementById("cpuBar").style.width = cpu + "%";
    document.getElementById("memoryBar").style.width = memory + "%";
    document.getElementById("diskBar").style.width = disk + "%";

    let message = "All servers are operating normally.";

    if (cpu > 75 || memory > 80 || disk > 80) {
        message = "Warning: High resource utilization detected!";
    }

    document.getElementById("activity").textContent = message;

    document.getElementById("lastUpdated").textContent =
        new Date().toLocaleString();
}

refreshMetrics();

</script>

</body>
</html>
