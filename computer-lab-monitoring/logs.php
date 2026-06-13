<?php
session_start();
require 'db.php';

if (!isset($_SESSION['admin_id'])) {
    header("Location: index.php");
    exit();
}

// Filters
$start_date = $_GET['start_date'] ?? '';
$end_date   = $_GET['end_date'] ?? '';
$student_id = $_GET['student_id'] ?? '';
$pc_number  = $_GET['pc_number'] ?? '';
$lab_location = $_GET['lab_location'] ?? '';

// Pagination parameters
$usage_page = isset($_GET['usage_page']) ? (int)$_GET['usage_page'] : 1;
$url_page = isset($_GET['url_page']) ? (int)$_GET['url_page'] : 1;
$activity_page = isset($_GET['activity_page']) ? (int)$_GET['activity_page'] : 1;
$items_per_page = 15;

// Build WHERE clause for all queries
function buildWhere($start_date, $end_date, $student_id, $pc_number, $lab_location) {
    $where = "WHERE 1";
    if ($start_date && $end_date) {
        $where .= " AND timestamp BETWEEN '$start_date 00:00:00' AND '$end_date 23:59:59'";
    }
    if ($student_id) {
        $where .= " AND student_id = '$student_id'";
    }
    if ($pc_number) {
        $where .= " AND pc_number = '$pc_number'";
    }
    if ($lab_location) {
        $where .= " AND lab_location = '$lab_location'";
    }
    return $where;
}

// Get data for all tables with pagination
$where = buildWhere($start_date, $end_date, $student_id, $pc_number, $lab_location);

// Usage logs - get total count
$usage_count_query = $conn->query("
    SELECT COUNT(*) as total 
    FROM usage_logs ul
    JOIN students s ON ul.student_id = s.id
    $where
");
$usage_total = $usage_count_query->fetch_assoc()['total'];
$usage_total_pages = ceil($usage_total / $items_per_page);
$usage_offset = ($usage_page - 1) * $items_per_page;

// Usage logs - get paginated data
$usage_logs = $conn->query("
    SELECT ul.*, s.name AS student_name
    FROM usage_logs ul
    JOIN students s ON ul.student_id = s.id
    $where
    ORDER BY ul.time_in DESC
    LIMIT $usage_offset, $items_per_page
");

// URL logs - get total count
$url_count_query = $conn->query("
    SELECT COUNT(*) as total 
    FROM url_logs ul
    LEFT JOIN students s ON ul.student_id = CAST(s.id AS CHAR)
    $where
");
$url_total = $url_count_query->fetch_assoc()['total'];
$url_total_pages = ceil($url_total / $items_per_page);
$url_offset = ($url_page - 1) * $items_per_page;

// URL logs - get paginated data
$url_logs = $conn->query("
    SELECT ul.*, s.name AS student_name, 
           CASE WHEN s.id IS NULL THEN 'NO MATCH' ELSE 'MATCHED' END AS match_status
    FROM url_logs ul
    LEFT JOIN students s ON ul.student_id = CAST(s.id AS CHAR)
    $where
    ORDER BY ul.timestamp DESC
    LIMIT $url_offset, $items_per_page
");

// Activity logs - get total count
$activity_count_query = $conn->query("
    SELECT COUNT(*) as total 
    FROM activity_logs al
    LEFT JOIN students s ON al.student_id = CAST(s.id AS CHAR)
    $where
");
$activity_total = $activity_count_query->fetch_assoc()['total'];
$activity_total_pages = ceil($activity_total / $items_per_page);
$activity_offset = ($activity_page - 1) * $items_per_page;

// Activity logs - get paginated data
$activity_logs = $conn->query("
    SELECT al.*, s.name AS student_name,
           CASE WHEN s.id IS NULL THEN 'NO MATCH' ELSE 'MATCHED' END AS match_status
    FROM activity_logs al
    LEFT JOIN students s ON al.student_id = CAST(s.id AS CHAR)
    $where
    ORDER BY al.timestamp DESC
    LIMIT $activity_offset, $items_per_page
");

// For filter dropdowns
$students = $conn->query("SELECT id, name FROM students");
$pcs      = $conn->query("SELECT DISTINCT pc_number FROM computers");
$labs     = $conn->query("SELECT DISTINCT lab_location FROM computers");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Comprehensive Activity Logs</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        /* Your existing CSS styles remain unchanged */
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="bi bi-clipboard2-data"></i> Lab Management
            </a>
            <div class="d-flex align-items-center">
                <a href="dashboard.php" class="btn btn-outline-primary me-2">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a href="logout.php" class="btn btn-outline-danger">
                    <i class="bi bi-box-arrow-right"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <div class="main-container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="mb-0">
                    <i class="bi bi-clipboard2-pulse"></i> Activity Logs
                </h3>
                <div class="text-muted">
                    <?= date('F j, Y') ?>
                </div>
            </div>

            <!-- Filter Section -->
            <div class="filter-section">
                <h5 class="mb-4"><i class="bi bi-funnel"></i> Filter Logs</h5>
                <form method="get" class="row g-3">
                    <input type="hidden" name="usage_page" value="1">
                    <input type="hidden" name="url_page" value="1">
                    <input type="hidden" name="activity_page" value="1">
                    <div class="col-md-2">
                        <label for="start_date" class="form-label">Start Date</label>
                        <input type="date" class="form-control" id="start_date" name="start_date" value="<?= htmlspecialchars($start_date) ?>">
                    </div>
                    <div class="col-md-2">
                        <label for="end_date" class="form-label">End Date</label>
                        <input type="date" class="form-control" id="end_date" name="end_date" value="<?= htmlspecialchars($end_date) ?>">
                    </div>
                    <div class="col-md-2">
                        <label for="student_id" class="form-label">Student</label>
                        <select class="form-select" id="student_id" name="student_id">
                            <option value="">All Students</option>
                            <?php while ($student = $students->fetch_assoc()): ?>
                                <option value="<?= $student['id'] ?>" <?= $student_id == $student['id'] ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($student['name']) ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label for="pc_number" class="form-label">PC Number</label>
                        <select class="form-select" id="pc_number" name="pc_number">
                            <option value="">All PCs</option>
                            <?php while ($pc = $pcs->fetch_assoc()): ?>
                                <option value="<?= $pc['pc_number'] ?>" <?= $pc_number == $pc['pc_number'] ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($pc['pc_number']) ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label for="lab_location" class="form-label">Lab Location</label>
                        <select class="form-select" id="lab_location" name="lab_location">
                            <option value="">All Labs</option>
                            <?php while ($lab = $labs->fetch_assoc()): ?>
                                <option value="<?= $lab['lab_location'] ?>" <?= $lab_location == $lab['lab_location'] ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($lab['lab_location']) ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary me-2">
                            <i class="bi bi-filter"></i> Apply Filters
                        </button>
                        <a href="logs.php" class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-counterclockwise"></i> Reset
                        </a>
                    </div>
                </form>
            </div>

            <!-- Usage Logs Section -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span><i class="bi bi-pc-display"></i> Computer Usage Logs</span>
                    <span class="badge bg-light text-dark">
                        <?= $usage_total ?> records (Page <?= $usage_page ?> of <?= $usage_total_pages ?>)
                    </span>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Student</th>
                                    <th>PC</th>
                                    <th>Lab</th>
                                    <th>Time In</th>
                                    <th>Time Out</th>
                                    <th>Duration</th>
                                </tr>
                            </thead>
                            <tbody>
                            <?php if ($usage_logs->num_rows > 0): ?>
                                <?php while ($row = $usage_logs->fetch_assoc()): ?>
                                    <?php
                                        $time_in = strtotime($row['time_in']);
                                        $time_out = $row['time_out'] ? strtotime($row['time_out']) : null;
                                        $duration = $time_out ? gmdate("H:i:s", $time_out - $time_in) : "<span class='badge bg-warning text-dark'>Ongoing</span>";
                                    ?>
                                    <tr>
                                        <td>
                                            <strong><?= htmlspecialchars($row['student_name']) ?></strong>
                                        </td>
                                        <td>
                                            <span class="badge bg-secondary">PC <?= htmlspecialchars($row['pc_number']) ?></span>
                                        </td>
                                        <td>
                                            <span class="badge bg-info"><?= htmlspecialchars($row['lab_location']) ?></span>
                                        </td>
                                        <td><?= date('M j, Y H:i', strtotime($row['time_in'])) ?></td>
                                        <td>
                                            <?= $row['time_out'] ? date('M j, Y H:i', strtotime($row['time_out'])) : '<span class="text-muted">N/A</span>' ?>
                                        </td>
                                        <td>
                                            <span class="duration-badge"><?= $duration ?></span>
                                        </td>
                                    </tr>
                                <?php endwhile; ?>
                            <?php else: ?>
                                <tr>
                                    <td colspan="6" class="text-center py-4 text-muted">
                                        <i class="bi bi-info-circle"></i> No usage logs found with current filters
                                    </td>
                                </tr>
                            <?php endif; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php if ($usage_total_pages > 1): ?>
                    <nav aria-label="Usage logs pagination">
                        <ul class="pagination justify-content-center">
                            <?php if ($usage_page > 1): ?>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['usage_page' => 1])) ?>">First</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['usage_page' => $usage_page - 1])) ?>">Previous</a>
                                </li>
                            <?php endif; ?>
                            
                            <?php for ($i = max(1, $usage_page - 2); $i <= min($usage_total_pages, $usage_page + 2); $i++): ?>
                                <li class="page-item <?= $i == $usage_page ? 'active' : '' ?>">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['usage_page' => $i])) ?>"><?= $i ?></a>
                                </li>
                            <?php endfor; ?>
                            
                            <?php if ($usage_page < $usage_total_pages): ?>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['usage_page' => $usage_page + 1])) ?>">Next</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['usage_page' => $usage_total_pages])) ?>">Last</a>
                                </li>
                            <?php endif; ?>
                        </ul>
                    </nav>
                    <?php endif; ?>
                </div>
            </div>

            <!-- URL Logs Section -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span><i class="bi bi-globe"></i> Website Visits</span>
                    <span class="badge bg-light text-dark">
                        <?= $url_total ?> records (Page <?= $url_page ?> of <?= $url_total_pages ?>)
                    </span>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Student</th>
                                    <th>PC</th>
                                    <th>Lab</th>
                                    <th>URL</th>
                                    <th>Timestamp</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                            <?php if ($url_logs->num_rows > 0): ?>
                                <?php while ($row = $url_logs->fetch_assoc()): ?>
                                    <tr class="<?= $row['match_status'] == 'NO MATCH' ? 'no-match' : '' ?>">
                                        <td>
                                            <?php if (isset($row['student_name'])): ?>
                                                <strong><?= htmlspecialchars($row['student_name']) ?></strong>
                                                <div class="text-muted small">ID: <?= htmlspecialchars($row['student_id']) ?></div>
                                            <?php else: ?>
                                                <?= htmlspecialchars($row['student_id']) ?>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <span class="badge bg-secondary">PC <?= htmlspecialchars($row['pc_number']) ?></span>
                                        </td>
                                        <td>
                                            <span class="badge bg-info"><?= htmlspecialchars($row['lab_location']) ?></span>
                                        </td>
                                        <td>
                                            <a href="<?= htmlspecialchars($row['url']) ?>" target="_blank" class="text-truncate d-inline-block" style="max-width: 200px;" title="<?= htmlspecialchars($row['url']) ?>">
                                                <?= htmlspecialchars($row['url']) ?>
                                            </a>
                                        </td>
                                        <td><?= date('M j, Y H:i', strtotime($row['timestamp'])) ?></td>
                                        <td>
                                            <span class="status-badge <?= $row['match_status'] == 'MATCHED' ? 'status-matched' : 'status-no-match' ?>">
                                                <?= htmlspecialchars($row['match_status']) ?>
                                            </span>
                                        </td>
                                    </tr>
                                <?php endwhile; ?>
                            <?php else: ?>
                                <tr>
                                    <td colspan="6" class="text-center py-4 text-muted">
                                        <i class="bi bi-info-circle"></i> No URL logs found with current filters
                                    </td>
                                </tr>
                            <?php endif; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php if ($url_total_pages > 1): ?>
                    <nav aria-label="URL logs pagination">
                        <ul class="pagination justify-content-center">
                            <?php if ($url_page > 1): ?>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['url_page' => 1])) ?>">First</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['url_page' => $url_page - 1])) ?>">Previous</a>
                                </li>
                            <?php endif; ?>
                            
                            <?php for ($i = max(1, $url_page - 2); $i <= min($url_total_pages, $url_page + 2); $i++): ?>
                                <li class="page-item <?= $i == $url_page ? 'active' : '' ?>">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['url_page' => $i])) ?>"><?= $i ?></a>
                                </li>
                            <?php endfor; ?>
                            
                            <?php if ($url_page < $url_total_pages): ?>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['url_page' => $url_page + 1])) ?>">Next</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['url_page' => $url_total_pages])) ?>">Last</a>
                                </li>
                            <?php endif; ?>
                        </ul>
                    </nav>
                    <?php endif; ?>
                </div>
            </div>

            <!-- Activity Logs Section -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span><i class="bi bi-activity"></i> System Activities</span>
                    <span class="badge bg-light text-dark">
                        <?= $activity_total ?> records (Page <?= $activity_page ?> of <?= $activity_total_pages ?>)
                    </span>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Student</th>
                                    <th>PC</th>
                                    <th>Lab</th>
                                    <th>Activity Type</th>
                                    <th>Data</th>
                                    <th>Timestamp</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                            <?php if ($activity_logs->num_rows > 0): ?>
                                <?php while ($row = $activity_logs->fetch_assoc()): ?>
                                    <tr class="<?= $row['match_status'] == 'NO MATCH' ? 'no-match' : '' ?>">
                                        <td>
                                            <?php if (isset($row['student_name'])): ?>
                                                <strong><?= htmlspecialchars($row['student_name']) ?></strong>
                                                <div class="text-muted small">ID: <?= htmlspecialchars($row['student_id']) ?></div>
                                            <?php else: ?>
                                                <?= htmlspecialchars($row['student_id']) ?>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <span class="badge bg-secondary">PC <?= htmlspecialchars($row['pc_number']) ?></span>
                                        </td>
                                        <td>
                                            <span class="badge bg-info"><?= htmlspecialchars($row['lab_location']) ?></span>
                                        </td>
                                        <td>
                                            <span class="badge bg-info text-dark"><?= htmlspecialchars($row['activity_type']) ?></span>
                                        </td>
                                        <td>
                                            <div class="json-data">
                                                <?= htmlspecialchars(json_encode(json_decode($row['data']), JSON_PRETTY_PRINT)) ?>
                                            </div>
                                        </td>
                                        <td><?= date('M j, Y H:i', strtotime($row['timestamp'])) ?></td>
                                        <td>
                                            <span class="status-badge <?= $row['match_status'] == 'MATCHED' ? 'status-matched' : 'status-no-match' ?>">
                                                <?= htmlspecialchars($row['match_status']) ?>
                                            </span>
                                        </td>
                                    </tr>
                                <?php endwhile; ?>
                            <?php else: ?>
                                <tr>
                                    <td colspan="7" class="text-center py-4 text-muted">
                                        <i class="bi bi-info-circle"></i> No activity logs found with current filters
                                    </td>
                                </tr>
                            <?php endif; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php if ($activity_total_pages > 1): ?>
                    <nav aria-label="Activity logs pagination">
                        <ul class="pagination justify-content-center">
                            <?php if ($activity_page > 1): ?>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['activity_page' => 1])) ?>">First</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['activity_page' => $activity_page - 1])) ?>">Previous</a>
                                </li>
                            <?php endif; ?>
                            
                            <?php for ($i = max(1, $activity_page - 2); $i <= min($activity_total_pages, $activity_page + 2); $i++): ?>
                                <li class="page-item <?= $i == $activity_page ? 'active' : '' ?>">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['activity_page' => $i])) ?>"><?= $i ?></a>
                                </li>
                            <?php endfor; ?>
                            
                            <?php if ($activity_page < $activity_total_pages): ?>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['activity_page' => $activity_page + 1])) ?>">Next</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="?<?= http_build_query(array_merge($_GET, ['activity_page' => $activity_total_pages])) ?>">Last</a>
                                </li>
                            <?php endif; ?>
                        </ul>
                    </nav>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-light py-4 mt-5">
        <div class="container text-center text-muted">
            <p class="mb-0">LabTrack Monitoring System &copy; <?= date('Y') ?></p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Tooltip initialization
        document.addEventListener('DOMContentLoaded', function() {
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl)
            });
        });
    </script>
</body>
</html>