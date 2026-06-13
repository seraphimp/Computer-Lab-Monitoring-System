<?php
require '../db.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents("php://input"), true);

$student_id = $data['student_id'] ?? '';
$pc_number = $data['pc_number'] ?? '';
$url = $data['url'] ?? '';

if (!$student_id || !$pc_number || !$url) {
    echo json_encode(['status' => 'error', 'message' => 'Missing data']);
    exit;
}

$stmt = $conn->prepare("INSERT INTO url_logs (student_id, pc_number, url) VALUES (?, ?, ?)");
$stmt->bind_param("iss", $student_id, $pc_number, $url);
$stmt->execute();

echo json_encode(['status' => 'success', 'message' => 'Logged']);
