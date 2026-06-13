<?php
header('Content-Type: application/json');
include('db_connect.php'); // Your DB connection file

$data = json_decode(file_get_contents('php://input'), true);
$student_id = $data['student_id'];
$pc_number = $data['pc_number'];
$history = $data['history'];

foreach ($history as $entry) {
    $url = $entry['url'];
    $title = $entry['title'];
    $browser = $entry['browser'];
    $timestamp = $entry['timestamp'];

    $stmt = $conn->prepare("INSERT INTO browsing_history (student_id, pc_number, url, title, browser, visit_time) VALUES (?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("ssssss", $student_id, $pc_number, $url, $title, $browser, $timestamp);
    $stmt->execute();
}

echo json_encode(['status' => 'success', 'message' => 'Browsing data logged']);
?>