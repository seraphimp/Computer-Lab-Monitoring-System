<?php
require 'db.php';
header('Content-Type: application/json');

$result = $conn->query("SELECT last_activity FROM system_status WHERE id = 1");
$data = $result->fetch_assoc();

echo json_encode([
    'last_activity' => $data['last_activity']
]);
?>