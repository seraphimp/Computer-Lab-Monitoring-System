<?php
header('Content-Type: application/json');
error_reporting(E_ALL);
ini_set('display_errors', 1);

$db_host = "localhost";
$db_user = "root";
$db_pass = "";
$db_name = "computer-monitoring-lab";

try {
    $conn = new mysqli($db_host, $db_user, $db_pass, $db_name);
    
    if ($conn->connect_error) {
        throw new Exception("Database connection failed: " . $conn->connect_error);
    }

    $json_input = file_get_contents('php://input');
    if (empty($json_input)) {
        throw new Exception("No data received");
    }

    $data = json_decode($json_input, true);
    if (json_last_error() !== JSON_ERROR_NONE) {
        throw new Exception("Invalid JSON data: " . json_last_error_msg());
    }

    // Validate required fields
    $required = ['student_id', 'pc_number', 'activity_type'];
    foreach ($required as $field) {
        if (!isset($data[$field])) {
            throw new Exception("Missing required field: $field");
        }
    }

    // Handle system status data
    if ($data['activity_type'] == 'system_status') {
        // Convert data to JSON string first
        $json_data = json_encode($data['data']);
        
        // Check for lab_location column
        $has_lab_location = $conn->query("SHOW COLUMNS FROM activity_logs LIKE 'lab_location'")->num_rows > 0;
        
        if ($has_lab_location) {
            $stmt = $conn->prepare("INSERT INTO activity_logs (student_id, pc_number, lab_location, activity_type, data, timestamp) VALUES (?, ?, ?, ?, ?, NOW())");
            $student_id = $data['student_id'];
            $pc_number = $data['pc_number'];
            $lab_location = $data['lab_location'] ?? 'unknown';
            $activity_type = $data['activity_type'];
            $stmt->bind_param("sssss", $student_id, $pc_number, $lab_location, $activity_type, $json_data);
        } else {
            $stmt = $conn->prepare("INSERT INTO activity_logs (student_id, pc_number, activity_type, data, timestamp) VALUES (?, ?, ?, ?, NOW())");
            $student_id = $data['student_id'];
            $pc_number = $data['pc_number'];
            $activity_type = $data['activity_type'];
            $stmt->bind_param("ssss", $student_id, $pc_number, $activity_type, $json_data);
        }
    } 
    // Handle URL visits
    elseif ($data['activity_type'] == 'url_visited') {
        if (!isset($data['data'])) {
            throw new Exception("Missing URL data");
        }
        
        // Extract domain from URL for better categorization
        $url = $data['data'];
        $domain = parse_url($url, PHP_URL_HOST);
        $path = parse_url($url, PHP_URL_PATH);
        $full_url = $domain . $path;
        
        $has_lab_location = $conn->query("SHOW COLUMNS FROM url_logs LIKE 'lab_location'")->num_rows > 0;
        
        if ($has_lab_location) {
            $stmt = $conn->prepare("INSERT INTO url_logs (student_id, pc_number, lab_location, url, domain, full_url, timestamp) VALUES (?, ?, ?, ?, ?, ?, NOW())");
            $student_id = $data['student_id'];
            $pc_number = $data['pc_number'];
            $lab_location = $data['lab_location'] ?? 'unknown';
            $stmt->bind_param("ssssss", $student_id, $pc_number, $lab_location, $url, $domain, $full_url);
        } else {
            $stmt = $conn->prepare("INSERT INTO url_logs (student_id, pc_number, url, domain, full_url, timestamp) VALUES (?, ?, ?, ?, ?, NOW())");
            $student_id = $data['student_id'];
            $pc_number = $data['pc_number'];
            $stmt->bind_param("sssss", $student_id, $pc_number, $url, $domain, $full_url);
        }
    } 
    else {
        throw new Exception("Invalid activity type");
    }

    if (!$stmt->execute()) {
        throw new Exception("Execute failed: " . $stmt->error);
    }

    echo json_encode([
        "status" => "success",
        "message" => "Activity logged"
    ]);

} catch (Exception $e) {
    http_response_code(400);
    echo json_encode([
        "status" => "error",
        "message" => $e->getMessage()
    ]);
} finally {
    if (isset($stmt)) $stmt->close();
    if (isset($conn)) $conn->close();
}
?>