<?php
header("Content-Type: application/json");
require_once 'db.php'; // Your database connection file

$pc_number = $_GET['pc_number'] ?? '';

if (empty($pc_number)) {
    echo json_encode(['success' => false, 'message' => 'PC number is required']);
    exit;
}

try {
    $stmt = $pdo->prepare("SELECT lab_location FROM computers WHERE pc_number = ?");
    $stmt->execute([$pc_number]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if ($result) {
        echo json_encode(['success' => true, 'location' => $result['lab_location']]);
    } else {
        echo json_encode(['success' => false, 'message' => 'PC not found']);
    }
} catch (PDOException $e) {
    echo json_encode(['success' => false, 'message' => 'Database error']);
}