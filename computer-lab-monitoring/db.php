<?php
$host = "localhost";
$user = "root";
$pass = ""; // change if you set a password
$db   = "computer-monitoring-lab"; // updated database name

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
