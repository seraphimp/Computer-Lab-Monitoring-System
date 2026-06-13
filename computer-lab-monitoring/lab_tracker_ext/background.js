chrome.tabs.onUpdated.addListener((tabId, changeInfo, tab) => {
    if (changeInfo.url) {
        // Send URL to your server
        fetch("http://localhost/computer-lab-monitoring/api/url_log.php", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                student_id: localStorage.getItem("student_id"),
                pc_number: localStorage.getItem("pc_number"),
                url: changeInfo.url
            })
        });
    }
});
