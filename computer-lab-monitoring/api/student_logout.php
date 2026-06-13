<?php
require '../db.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents("php://input"), true);
$pc_number = $data['pc_number'] ?? '';

$response = ['status' => 'error', 'message' => 'Invalid request'];

if ($pc_number) {
    // Get current student using this PC
    $stmt = $conn->prepare("SELECT current_student_id FROM computers WHERE pc_number = ?");
    $stmt->bind_param("s", $pc_number);
    $stmt->execute();
    $result = $stmt->get_result()->fetch_assoc();
    $student_id = $result['current_student_id'] ?? null;

    if ($student_id) {
        // Update usage_logs to set time_out
        $stmt = $conn->prepare("UPDATE usage_logs SET time_out = NOW() WHERE student_id = ? AND pc_number = ? AND time_out IS NULL");
        $stmt->bind_param("is", $student_id, $pc_number);
        $stmt->execute();

        // Free up the PC
        $stmt = $conn->prepare("UPDATE computers SET status = 'available', current_student_id = NULL WHERE pc_number = ?");
        $stmt->bind_param("s", $pc_number);
        $stmt->execute();

        $response = ['status' => 'success', 'message' => 'Logout successful'];
    } else {
        $response['message'] = 'No active user on this PC.';
    }
}

echo json_encode($response);


