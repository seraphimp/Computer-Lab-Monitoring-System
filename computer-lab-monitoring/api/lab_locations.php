<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require '../db.php'; // Ensure this returns a valid $conn (MySQLi connection)

header('Content-Type: application/json');

try {
    $query = "SELECT DISTINCT lab_location FROM computers WHERE lab_location IS NOT NULL";
    $stmt = $conn->prepare($query);

    if (!$stmt) {
        throw new Exception("Prepare failed: " . $conn->error);
    }

    $stmt->execute();

    $result = $stmt->get_result();

    $locations = [];
    while ($row = $result->fetch_assoc()) {
        $locations[] = $row['lab_location'];
    }

    echo json_encode([
        "status" => "success",
        "locations" => $locations
    ]);
} catch (Exception $e) {
    echo json_encode([
        "status" => "error",
        "message" => $e->getMessage()
    ]);
}
?>
