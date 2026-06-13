<?php
require 'db.php';

$sql = "
    SELECT s.name AS student_name, u.pc_number, u.url, u.timestamp AS last_active, l.time_in
    FROM url_logs u
    JOIN students s ON u.student_id = s.id
    LEFT JOIN usage_logs l ON u.student_id = l.student_id AND l.time_out IS NULL
    INNER JOIN (
        SELECT student_id, MAX(timestamp) AS latest
        FROM url_logs
        GROUP BY student_id
    ) latest_logs ON u.student_id = latest_logs.student_id AND u.timestamp = latest_logs.latest
    ORDER BY u.timestamp DESC
";

$result = $conn->query($sql);

while ($row = $result->fetch_assoc()):
?>
<tr>
    <td><?= htmlspecialchars($row['student_name']) ?></td>
    <td><?= htmlspecialchars($row['pc_number']) ?></td>
    <td><?= htmlspecialchars($row['time_in']) ?: '<span class="text-warning">N/A</span>' ?></td>
    <td><a href="<?= htmlspecialchars($row['url']) ?>" target="_blank"><?= htmlspecialchars($row['url']) ?></a></td>
    <td><?= htmlspecialchars($row['last_active']) ?></td>
</tr>
<?php endwhile; ?>
