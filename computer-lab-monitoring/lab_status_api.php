<?php
require 'db.php';

$location = isset($_GET['location']) ? $_GET['location'] : 'Main Lab';

$sql = "SELECT c.pc_number, c.status, c.lab_location, s.name AS student_name
        FROM computers c
        LEFT JOIN students s ON c.current_student_id = s.id
        WHERE c.lab_location = ?
        ORDER BY c.pc_number ASC";

$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $location);
$stmt->execute();
$result = $stmt->get_result();
$computers = $result->fetch_all(MYSQLI_ASSOC);

header('Content-Type: application/json');
echo json_encode($computers);