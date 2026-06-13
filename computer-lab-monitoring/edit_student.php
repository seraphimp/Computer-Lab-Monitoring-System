<?php
require 'db.php';
$id = $_GET['id'];
$student = $conn->query("SELECT * FROM students WHERE id = $id")->fetch_assoc();

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $name  = $_POST['name'];
    $email = $_POST['email'];

    $stmt = $conn->prepare("UPDATE students SET name=?, email=? WHERE id=?");
    $stmt->bind_param("ssi", $name, $email, $id);
    $stmt->execute();
    header("Location: students.php");
    exit();
}
?>

<form method="POST" style="margin: 20px;">
    <h3>Edit Student</h3>
    <input type="text" name="name" value="<?= $student['name']; ?>" class="form-control mb-2" required>
    <input type="email" name="email" value="<?= $student['email']; ?>" class="form-control mb-2" required>
    <button class="btn btn-warning">Update Student</button>
</form>
