<?php
header("Content-Type: application/json");
require_once 'db_config.php'; // Your database connection file

try {
    $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // Get all unique lab locations from computers table
    $stmt = $conn->query("SELECT DISTINCT lab_location FROM computers");
    $locations = $stmt->fetchAll(PDO::FETCH_COLUMN);
    
    echo json_encode($locations);
} catch(PDOException $e) {
    // Fallback if error occurs
    echo json_encode(["Main Lab"]);
}