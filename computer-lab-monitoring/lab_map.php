<?php
session_start();
require 'db.php';
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

if (!isset($_SESSION['admin_id'])) {
    header("Location: index.php");
    exit();
}

// Create tables with proper constraints - FIXED SYNTAX
$conn->query("CREATE TABLE IF NOT EXISTS lab_locations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)");

$conn->query("CREATE TABLE IF NOT EXISTS computers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pc_number VARCHAR(10) NOT NULL,
    lab_location VARCHAR(50) NOT NULL,
    status ENUM('available', 'in_use') DEFAULT 'available',
    current_student_id INT NULL,
    FOREIGN KEY (current_student_id) REFERENCES students(id),
    FOREIGN KEY (lab_location) REFERENCES lab_locations(name)
        ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY unique_pc_per_lab (pc_number, lab_location)
)");

// Create system status table if not exists - FIXED SYNTAX
$conn->query("CREATE TABLE IF NOT EXISTS system_status (
    id INT PRIMARY KEY DEFAULT 1,
    last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT only_one_row CHECK (id = 1)
)");

// [Rest of your existing code...]

// Initialize system status if empty
$conn->query("INSERT IGNORE INTO system_status (id) VALUES (1)");

// Handle form submissions
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Add new computer
    if (isset($_POST['add_computer'])) {
        $pc_number = trim($_POST['pc_number']);
        $lab_location = trim($_POST['lab_location']);
        
        if (!is_numeric($pc_number) || $pc_number <= 0) {
            $_SESSION['error'] = "PC number must be a positive number";
            header("Location: lab_map.php?location=" . urlencode($lab_location));
            exit();
        }
        
        $formatted_pc_number = 'PC-' . str_pad($pc_number, 2, '0', STR_PAD_LEFT);
        
        try {
            $stmt = $conn->prepare("INSERT INTO computers (pc_number, lab_location, status) VALUES (?, ?, 'available')");
            $stmt->bind_param("ss", $formatted_pc_number, $lab_location);
            $stmt->execute();
            $stmt->close();
            
            $_SESSION['success'] = "Computer $formatted_pc_number added to $lab_location!";
        } catch (mysqli_sql_exception $e) {
            if ($e->getCode() === 1062) {
                $_SESSION['error'] = "PC $formatted_pc_number already exists in $lab_location!";
            } else {
                $_SESSION['error'] = "Database error: " . $e->getMessage();
            }
        }
        
        header("Location: lab_map.php?location=" . urlencode($lab_location));
        exit();
    }
    
    // Add new location
    if (isset($_POST['add_location'])) {
        $new_location = trim($_POST['new_location']);
        
        if (empty($new_location)) {
            $_SESSION['error'] = "Location name cannot be empty";
        } else {
            try {
                $stmt = $conn->prepare("INSERT INTO lab_locations (name) VALUES (?)");
                $stmt->bind_param("s", $new_location);
                $stmt->execute();
                $stmt->close();
                $_SESSION['success'] = "Location '$new_location' added!";
            } catch (mysqli_sql_exception $e) {
                $_SESSION['error'] = ($e->getCode() === 1062) 
                    ? "Location '$new_location' already exists!" 
                    : "Database error: " . $e->getMessage();
            }
        }
        
        header("Location: lab_map.php");
        exit();
    }
    
    // Delete computer
    if (isset($_POST['delete_computer'])) {
        $pc_id = (int)$_POST['pc_id'];
        $lab_location = trim($_POST['lab_location']);
        
        try {
            // Check if PC is in use
            $stmt = $conn->prepare("SELECT status FROM computers WHERE id = ?");
            $stmt->bind_param("i", $pc_id);
            $stmt->execute();
            $result = $stmt->get_result();
            
            if ($result->num_rows === 1) {
                $pc = $result->fetch_assoc();
                if ($pc['status'] === 'in_use') {
                    $_SESSION['error'] = "Cannot delete a PC that is currently in use!";
                } else {
                    $delete = $conn->prepare("DELETE FROM computers WHERE id = ?");
                    $delete->bind_param("i", $pc_id);
                    $delete->execute();
                    $_SESSION['success'] = "PC deleted successfully!";
                }
            } else {
                $_SESSION['error'] = "PC not found!";
            }
        } catch (Exception $e) {
            $_SESSION['error'] = "Error deleting PC: " . $e->getMessage();
        }
        
        header("Location: lab_map.php?location=" . urlencode($lab_location));
        exit();
    }
}

// Fetch all lab locations
$all_locations = $conn->query("SELECT name FROM lab_locations ORDER BY name")->fetch_all(MYSQLI_ASSOC);

// Get selected location
$selected_location = $_GET['location'] ?? ($all_locations[0]['name'] ?? 'Main Lab');

// Fetch computers for selected location
$computers = [];
$stmt = $conn->prepare("
    SELECT c.id, c.pc_number, c.status, c.lab_location, s.name AS student_name
    FROM computers c
    LEFT JOIN students s ON c.current_student_id = s.id
    WHERE c.lab_location = ?
    ORDER BY c.pc_number ASC
");
$stmt->bind_param("s", $selected_location);
$stmt->execute();
$result = $stmt->get_result();
$computers = $result->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get last activity timestamp for auto-refresh
$last_activity = $conn->query("SELECT last_activity FROM system_status WHERE id = 1")->fetch_assoc()['last_activity'];

// Count stats
$available = array_filter($computers, fn($pc) => $pc['status'] === 'available');
$in_use = array_filter($computers, fn($pc) => $pc['status'] === 'in_use');
$total = count($computers);
$utilization = $total > 0 ? round((count($in_use) / $total * 100)) : 0;
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lab Map</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary: #4361ee;
            --secondary: #3f37c9;
            --success: #4cc9f0;
            --danger: #f72585;
            --light: #f8f9fa;
            --dark: #212529;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f5f7fb;
        }
        
        .sidebar {
            background: linear-gradient(180deg, var(--primary), var(--secondary));
            color: white;
            height: 100vh;
            position: fixed;
            padding: 20px 0;
        }
        
        .main-content {
            margin-left: 250px;
            padding: 30px;
        }
        
        .pc-tile {
            width: 100%;
            height: 120px;
            border-radius: 12px;
            padding: 15px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            position: relative;
            cursor: pointer;
        }
        
        .pc-tile:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
        }
        
        .pc-tile.available { 
            background: linear-gradient(135deg, #4cc9f0, #4895ef);
        }
        
        .pc-tile.in_use { 
            background: linear-gradient(135deg, #f72585, #b5179e);
        }
        
        .pc-number {
            font-size: 1.5rem;
            margin-bottom: 5px;
            font-weight: bold;
        }
        
        .status {
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .student-name {
            font-size: 0.8rem;
            margin-top: 5px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            max-width: 90%;
            font-weight: 500;
        }
        
        .lab-location {
            position: absolute;
            bottom: 5px;
            font-size: 0.7rem;
            opacity: 0.8;
        }

        .nav-link {
            color: rgba(255, 255, 255, 0.8);
            padding: 12px 20px;
            margin: 5px 0;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .nav-link:hover, .nav-link.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
        }
        
        .nav-link i {
            margin-right: 10px;
            font-size: 1.1rem;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: var(--primary);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }
        
        .alert {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 9999;
            min-width: 300px;
        }
        
        .stats-value {
            font-size: 1.8rem;
            font-weight: bold;
            color: var(--primary);
        }
        
        .stats-label {
            font-size: 0.9rem;
            color: #6c757d;
        }
          .pc-actions {
            position: absolute;
            top: 5px;
            right: 5px;
            opacity: 0;
            transition: opacity 0.3s;
        }
        
        .pc-tile:hover .pc-actions {
            opacity: 1;
        }
        
        .delete-btn {
            background: rgba(0,0,0,0.3);
            border: none;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }
        
        .delete-btn:hover {
            background: var(--danger);
        }
    </style>
</head>
<body>
    <?php if (isset($_SESSION['success'])): ?>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <?= $_SESSION['success'] ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <?php unset($_SESSION['success']); ?>
    <?php endif; ?>
    
    <?php if (isset($_SESSION['error'])): ?>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <?= $_SESSION['error'] ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <?php unset($_SESSION['error']); ?>
    <?php endif; ?>

    <div class="sidebar col-md-3 col-lg-2">
        <div class="d-flex flex-column h-100">
            <div class="text-center mb-4">
                <h4>Lab Management</h4>
            </div>
            
            <nav class="flex-grow-1">
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard.php">
                            <i class="bi bi-speedometer2"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="students.php">
                            <i class="bi bi-people-fill"></i> Students
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="lab_map.php">
                            <i class="bi bi-grid-3x3-gap-fill"></i> Lab Map
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logs.php">
                            <i class="bi bi-list-check"></i> Usage Logs
                        </a>
                    </li>
                </ul>
            </nav>
            
            <div class="mt-auto p-3">
                <div class="d-flex align-items-center">
                    <div class="user-avatar me-2">
                        <?= strtoupper(substr($_SESSION['admin_name'], 0, 1)) ?>
                    </div>
                    <div>
                        <div class="fw-bold"><?= $_SESSION['admin_name'] ?></div>
                        <small>Admin</small>
                    </div>
                    <a href="logout.php" class="ms-auto text-white">
                        <i class="bi bi-box-arrow-right"></i>
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold mb-1">Computer Lab Map</h2>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Lab Map</li>
                    </ol>
                </nav>
            </div>
            <div class="d-flex align-items-center">
                <span class="me-3 text-muted" id="last-updated">Last updated: <?= date('H:i:s') ?></span>
                <button class="btn btn-sm btn-outline-secondary" id="manual-refresh">
                    <i class="bi bi-arrow-clockwise"></i> Refresh
                </button>
            </div>
        </div>
        
        <!-- Location Selector -->
        <div class="card mb-4">
            <div class="card-body">
                <h5 class="card-title">Lab Location</h5>
                <div class="d-flex flex-wrap align-items-center">
                    <?php foreach ($all_locations as $location): ?>
                        <a href="lab_map.php?location=<?= urlencode($location['name']) ?>" 
                           class="btn btn-sm <?= $selected_location === $location['name'] ? 'btn-primary' : 'btn-outline-primary' ?> me-2 mb-2">
                            <?= htmlspecialchars($location['name']) ?>
                        </a>
                    <?php endforeach; ?>
                    <button class="btn btn-sm btn-success mb-2" data-bs-toggle="modal" data-bs-target="#addLocationModal">
                        <i class="bi bi-plus"></i> Add Location
                    </button>
                </div>
            </div>
        </div>
        
        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body">
                        <div class="stats-value"><?= count($available) ?></div>
                        <div class="stats-label">Available Computers</div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body">
                        <div class="stats-value"><?= count($in_use) ?></div>
                        <div class="stats-label">Computers in Use</div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body">
                        <div class="stats-value"><?= $total ?></div>
                        <div class="stats-label">Total Computers</div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body">
                        <div class="stats-value"><?= $utilization ?>%</div>
                        <div class="stats-label">Lab Utilization</div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Add Computer Form -->
        <div class="card mb-4">
            <div class="card-body">
                <h5 class="card-title">Add New Computer</h5>
                <form method="POST" class="row g-3">
                    <div class="col-md-3">
                        <label for="pc_number" class="form-label">PC Number</label>
                        <div class="input-group">
                            <span class="input-group-text">PC-</span>
                            <input type="number" class="form-control" id="pc_number" name="pc_number" required min="1" placeholder="01">
                        </div>
                    </div>
                    <div class="col-md-5">
                        <label for="lab_location" class="form-label">Lab Location</label>
                        <select class="form-select" id="lab_location" name="lab_location" required>
                            <?php foreach ($all_locations as $location): ?>
                                <option value="<?= htmlspecialchars($location['name']) ?>" <?= $selected_location === $location['name'] ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($location['name']) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-md-4 d-flex align-items-end">
                        <button type="submit" name="add_computer" class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> Add Computer
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Lab Computers -->
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h4><?= htmlspecialchars($selected_location) ?></h4>
        <small class="text-muted">Showing <?= count($computers) ?> computers</small>
    </div>
    <div id="lab-map" class="row row-cols-2 row-cols-sm-3 row-cols-md-4 row-cols-lg-5 g-3">
        <?php foreach ($computers as $pc): ?>
            <div class="col">
                <div class="pc-tile <?= $pc['status'] === 'available' ? 'available' : 'in_use' ?>">
                    <div class="pc-actions">
                        <form method="POST" class="delete-form">
                            <input type="hidden" name="pc_id" value="<?= $pc['id'] ?>">
                            <input type="hidden" name="lab_location" value="<?= htmlspecialchars($pc['lab_location']) ?>">
                            <button type="submit" name="delete_computer" class="delete-btn" title="Delete PC">
                                <i class="bi bi-trash"></i>
                            </button>
                        </form>
                    </div>
                    <div class="pc-number"><?= htmlspecialchars($pc['pc_number']) ?></div>
                    <div class="status"><?= $pc['status'] === 'available' ? 'Available' : 'In Use' ?></div>
                    <?php if ($pc['status'] === 'in_use'): ?>
                        <div class="student-name" title="<?= htmlspecialchars($pc['student_name']) ?>">
                            <i class="bi bi-person-fill"></i> <?= htmlspecialchars($pc['student_name']) ?>
                        </div>
                    <?php endif; ?>
                    <div class="lab-location">
                        <?= htmlspecialchars($pc['lab_location']) ?>
                    </div>
                </div>
            </div>
        <?php endforeach; ?>
    </div>

    <!-- Add Location Modal -->
    <div class="modal fade" id="addLocationModal" tabindex="-1" aria-labelledby="addLocationModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="addLocationModalLabel">Add New Lab Location</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form method="POST">
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="new_location" class="form-label">Location Name</label>
                            <input type="text" class="form-control" id="new_location" name="new_location" required>
                            <small class="text-muted">Example: Lab-01, Lab-02, etc.</small>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" name="add_location" class="btn btn-primary">Add Location</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Refresh functionality
        document.getElementById('manual-refresh').addEventListener('click', function() {
            window.location.reload();
        });
        
        // Initialize modal
        var addLocationModal = new bootstrap.Modal(document.getElementById('addLocationModal'));
        
        // Auto-refresh every 30 seconds
        setInterval(function() {
            document.getElementById('last-updated').textContent = 'Last updated: ' + new Date().toLocaleTimeString();
            window.location.reload();
        }, 30000);
        
        // Auto-dismiss alerts after 5 seconds
        setTimeout(function() {
            var alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                var bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            });
        }, 5000);
        
        // PC number input validation
        document.getElementById('pc_number').addEventListener('input', function(e) {
            this.value = this.value.replace(/[^0-9]/g, '');
            if (this.value.length > 2) {
                this.value = this.value.slice(0, 2);
            }
        });
        
        // Make PC tiles clickable (for future functionality)
        document.querySelectorAll('.pc-tile').forEach(tile => {
            tile.addEventListener('click', function() {
                // Add functionality here for when a PC is clicked
                console.log('PC clicked:', this.querySelector('.pc-number').textContent);
            });
        });

        function checkForUpdates() {
            fetch('get_last_activity.php')
                .then(response => response.json())
                .then(data => {
                    if (new Date(data.last_activity) > new Date('<?= $last_activity ?>')) {
                        console.log('Refresh triggered by activity');
                        window.location.reload();
                    }
                })
                .catch(error => console.error('Error checking activity:', error));
        }
        
        // Check every 5 seconds
        setInterval(checkForUpdates, 5000);
        
        // Confirm before deleting
        document.querySelectorAll('.delete-form').forEach(form => {
            form.addEventListener('submit', function(e) {
                if (!confirm('Are you sure you want to delete this PC?')) {
                    e.preventDefault();
                }
            });
        });
    </script>
</body>
</html>