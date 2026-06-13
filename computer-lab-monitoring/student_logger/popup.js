document.addEventListener("DOMContentLoaded", () => {
  chrome.storage.local.get(["student_id", "pc_number"], (data) => {
    document.getElementById("studentId").value = data.student_id || "";
    document.getElementById("pcNumber").value = data.pc_number || "";
  });

  document.getElementById("saveBtn").addEventListener("click", () => {
    const studentId = document.getElementById("studentId").value.trim();
    const pcNumber = document.getElementById("pcNumber").value.trim();

    chrome.storage.local.set({ student_id: studentId, pc_number: pcNumber }, () => {
      alert("✅ Info saved. You can close this.");
    });
  });
});
