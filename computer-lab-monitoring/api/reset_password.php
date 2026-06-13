<?php
require '../db.php';
header('Content-Type: application/json');

// Start session for rate limiting
session_start();

// Rate limiting
$ip = $_SERVER['REMOTE_ADDR'];
$rate_limit_key = "reset_attempts_$ip";
$max_attempts = 3;
$lockout_time = 300; // 5 minutes

if (isset($_SESSION[$rate_limit_key]) && $_SESSION[$rate_limit_key]['attempts'] >= $max_attempts) {
    $remaining_time = $lockout_time - (time() - $_SESSION[$rate_limit_key]['time']);
    if ($remaining_time > 0) {
        echo json_encode(['status' => 'error', 'message' => "Too many attempts. Try again in $remaining_time seconds."]);
        exit;
    } else {
        unset($_SESSION[$rate_limit_key]);
    }
}

$rawInput = file_get_contents("php://input");
$data = json_decode($rawInput, true);

// Validate input
if (empty($data['student_id']) || empty($data['new_password'])) {
    echo json_encode(["status" => "error", "message" => "Missing student ID or password"]);
    exit;
}

$student_id = trim($data['student_id']);
$new_password = trim($data['new_password']);

// Password requirements
if (strlen($new_password) < 6) {
    echo json_encode(["status" => "error", "message" => "Password must be at least 6 characters"]);
    exit;
}

// Begin transaction
$conn->begin_transaction();

try {
    // Check if student exists
    $stmt = $conn->prepare("SELECT student_id FROM students WHERE student_id = ?");
    $stmt->bind_param("s", $student_id);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
        if (!isset($_SESSION[$rate_limit_key])) {
            $_SESSION[$rate_limit_key] = ['attempts' => 1, 'time' => time()];
        } else {
            $_SESSION[$rate_limit_key]['attempts']++;
        }
        echo json_encode(["status" => "error", "message" => "Student not found"]);
        exit;
    }

    // Hash password using SHA-256 (consistent with add_student.php)
    $hashed_password = hash('sha256', $new_password);

    // Update password
    $stmt = $conn->prepare("UPDATE students SET password = ? WHERE student_id = ?");
    $stmt->bind_param("ss", $hashed_password, $student_id);

    if ($stmt->execute()) {
        $conn->commit();
        
        // Clear rate limiting on success
        if (isset($_SESSION[$rate_limit_key])) {
            unset($_SESSION[$rate_limit_key]);
        }
        
        echo json_encode(["status" => "success", "message" => "Password updated successfully"]);
    } else {
        throw new Exception("Database update failed");
    }
} catch (Exception $e) {
    $conn->rollback();
    error_log("Password reset error: " . $e->getMessage());
    echo json_encode(["status" => "error", "message" => "Failed to update password"]);
}

$conn->close();
?>