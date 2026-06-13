<?php
session_start();
if (!isset($_SESSION['admin_id'])) {
    header("Location: index.php");
    exit();
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Live Monitor (Real-time)</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script>
    function fetchLiveData() {
        fetch('live_activity_data.php')
            .then(res => res.text())
            .then(html => {
                document.getElementById('live-body').innerHTML = html;
            });
    }

    // Refresh every 5 seconds
    setInterval(fetchLiveData, 5000);
    window.onload = fetchLiveData;
    </script>
</head>
<body>
<div class="container mt-4">
    <h3>🔁 Real-Time Student Activity</h3>
    <a href="dashboard.php" class="btn btn-secondary mb-3">← Back to Dashboard</a>

    <table class="table table-bordered table-striped">
        <thead>
            <tr>
                <th>Student</th>
                <th>PC Number</th>
                <th>Time In</th>
                <th>Last Visited URL</th>
                <th>Last Active</th>
            </tr>
        </thead>
        <tbody id="live-body">
            <!-- Loaded by AJAX -->
            <tr><td colspan="5" class="text-center text-muted">Loading...</td></tr>
        </tbody>
    </table>
</div>
</body>
</html>
