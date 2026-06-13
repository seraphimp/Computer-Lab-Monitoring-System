function sendUrlToServer(studentId, pcNumber, url) {
  fetch('http://localhost/computer-lab-monitoring/api/url_log.php', {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ student_id: studentId, pc_number: pcNumber, url: url })
  })
  .then(res => res.text())
  .then(data => console.log("✅ Sent:", data))
  .catch(err => console.error("❌ Error:", err));
}

function logActiveTabUrl() {
  chrome.storage.local.get(["student_id", "pc_number"], (data) => {
    if (!data.student_id || !data.pc_number) return;

    chrome.tabs.query({ active: true, lastFocusedWindow: true }, (tabs) => {
      if (tabs.length > 0) {
        sendUrlToServer(data.student_id, data.pc_number, tabs[0].url);
      }
    });
  });
}

// 🔁 Run every 10 seconds
setInterval(logActiveTabUrl, 10000);
