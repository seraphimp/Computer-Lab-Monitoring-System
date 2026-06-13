<?php
header("Content-Type: application/json");
require_once 'db.php'; // Your database configuration file

$pc_number = $_GET['pc_number'] ?? '';

if (empty($pc_number)) {
    echo json_encode(['success' => false, 'message' => 'PC number is required']);
    exit;
}

try {
    $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    $stmt = $conn->prepare("SELECT lab_location FROM computers WHERE pc_number = :pc_number");
    $stmt->bindParam(':pc_number', $pc_number);
    $stmt->execute();
    
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if ($result) {
        echo json_encode(['success' => true, 'location' => $result['lab_location']]);
    } else {
        echo json_encode(['success' => false, 'message' => 'PC not found']);
    }
} catch(PDOException $e) {
    echo json_encode(['success' => false, 'message' => 'Database error: ' . $e->getMessage()]);
}