<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);

require '../db.php';

header('Content-Type: application/json');
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type");

// Get input data
$input = file_get_contents('php://input');
$data = json_decode($input, true);

// Validate input
if (empty($input) || json_last_error() !== JSON_ERROR_NONE) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'message' => 'Invalid request data']);
    exit;
}

// Required fields
$required = ['student_id', 'password', 'pc_number', 'lab_location'];
if (array_diff($required, array_keys($data))) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'message' => 'Missing required fields']);
    exit;
}

// Sanitize inputs
$student_id = $conn->real_escape_string(trim($data['student_id']));
$password = trim($data['password']); // Plain text password
$pc_number = $conn->real_escape_string(trim($data['pc_number']));
$lab_location = $conn->real_escape_string(trim($data['lab_location']));

// Hash the password with SHA-256
$hashed_password = hash('sha256', $password);

try {
    // Verify credentials
    $stmt = $conn->prepare("SELECT id, password FROM students WHERE student_id = ?");
    $stmt->bind_param("s", $student_id);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows !== 1) {
        echo json_encode(['status' => 'error', 'message' => 'Invalid credentials']);
        exit;
    }

    $student = $result->fetch_assoc();
    
    // Compare hashes
    if ($hashed_password !== $student['password']) {
        echo json_encode(['status' => 'error', 'message' => 'Invalid credentials']);
        exit;
    }

    // Check PC availability
    $check = $conn->prepare("SELECT status FROM computers WHERE pc_number = ? AND lab_location = ?");
    $check->bind_param("ss", $pc_number, $lab_location);
    $check->execute();
    $pc = $check->get_result()->fetch_assoc();

    if (!$pc) {
        echo json_encode(['status' => 'error', 'message' => 'PC not found']);
        exit;
    }

    if ($pc['status'] === 'in_use') {
        echo json_encode(['status' => 'error', 'message' => 'PC in use']);
        exit;
    }

    // Update PC status
    $update = $conn->prepare("UPDATE computers SET status = 'in_use', current_student_id = ? WHERE pc_number = ? AND lab_location = ?");
    $update->bind_param("iss", $student['id'], $pc_number, $lab_location);
    $update->execute();

    // Log the session
    @$conn->query("INSERT INTO usage_logs (student_id, pc_number, lab_location, time_in) VALUES ({$student['id']}, '$pc_number', '$lab_location', NOW())");

    echo json_encode(['status' => 'success', 'message' => 'Login successful']);

} catch (Exception $e) {
    error_log("Login error: " . $e->getMessage());
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Server error']);
}
?>