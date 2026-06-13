<?php
require '../db.php';

// Test with known values
$test_password = 'password123'; // Try the password you're using
$student_id = '2023001';

// Hash the password using same method as Python
$hashed_test = hash('sha256', $test_password);

// Get stored hash
$stmt = $conn->prepare("SELECT password FROM students WHERE student_id = ?");
$stmt->bind_param("s", $student_id);
$stmt->execute();
$result = $stmt->get_result();
$student = $result->fetch_assoc();

echo "<pre>";
echo "Test Password: $test_password\n";
echo "Hashed (PHP): $hashed_test\n";
echo "Stored Hash: {$student['password']}\n";
echo "Match: " . ($hashed_test === $student['password'] ? 'YES' : 'NO') . "\n";

// Now test with Python's hashing
$python_hash = 'c63c294a92e253e7f7a3e5417a95e6ae598b68d82d5136d18c8fa9d992474799';
echo "\nPython's Hash: $python_hash\n";
echo "Match with Python: " . ($python_hash === $student['password'] ? 'YES' : 'NO') . "\n";
echo "</pre>";
?>