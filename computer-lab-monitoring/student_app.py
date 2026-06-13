import tkinter as tk
from tkinter import ttk, messagebox
import requests
from tkinter import font as tkfont
import threading
import time
import psutil
import socket
from urllib.parse import urlparse
import json
from datetime import datetime
import webbrowser

# ====================== CONFIGURATION ======================
API_URL = "http://localhost/computer-lab-monitoring/api/"
ACTIVITY_INTERVAL = 60  # Seconds between activity reports
URL_MONITOR_INTERVAL = 5  # Seconds between URL checks
DEBUG_MODE = True  # Set to False in production
MAX_LOGIN_ATTEMPTS = 3
LOG_FILE = "activity_monitor.log"

# ====================== UTILITY FUNCTIONS ======================
def write_log(message):
    """Write messages to log file with timestamp"""
    timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    with open(LOG_FILE, "a") as f:
        f.write(f"[{timestamp}] {message}\n")
    if DEBUG_MODE:
        print(f"[{timestamp}] {message}")

def is_internet_available():
    """Check if internet connection is available"""
    try:
        socket.create_connection(("8.8.8.8", 53), timeout=3)
        return True
    except OSError:
        return False

# ====================== MAIN APPLICATION ======================
class StudentApp:
    def __init__(self, root):
        self.root = root
        self.setup_ui()
        self.logged_in = False
        self.login_attempts = 0
        self.student_id = ""
        self.pc_number = ""
        self.activity_thread = None
        self.url_monitor_thread = None
        self.last_urls = set()
        self.last_activity = {}
        
        # Initialize logging
        write_log("Application started")
        
    def setup_ui(self):
        """Initialize the user interface"""
        self.root.title("Student Lab Login System")
        self.root.geometry("450x500")
        self.root.resizable(False, False)

        # Set theme colors
        self.bg_color = "#f0f0f0"
        self.primary_color = "#4a6fa5"
        self.secondary_color = "#166088"
        self.success_color = "#2e933c"
        self.danger_color = "#d64045"
        self.warning_color = "#ff9f1c"

        self.root.configure(bg=self.bg_color)

        # Custom font
        self.title_font = tkfont.Font(family="Helvetica", size=14, weight="bold")
        self.label_font = tkfont.Font(family="Helvetica", size=10)
        self.button_font = tkfont.Font(family="Helvetica", size=10, weight="bold")

        # Header Frame
        header_frame = tk.Frame(self.root, bg=self.primary_color, height=80)
        header_frame.pack(fill=tk.X)
        header_frame.pack_propagate(0)

        tk.Label(header_frame, 
                text="🖥️ Computer Lab Monitoring System", 
                font=self.title_font, 
                bg=self.primary_color, 
                fg="white").pack(expand=True)

        # Main Frame
        main_frame = tk.Frame(self.root, bg=self.bg_color, padx=20, pady=20)
        main_frame.pack(expand=True, fill=tk.BOTH)

        # Form Fields
        field_frame = tk.Frame(main_frame, bg=self.bg_color)
        field_frame.pack(pady=10)

        # Student ID
        tk.Label(field_frame, 
                text="Student ID:", 
                font=self.label_font, 
                bg=self.bg_color, 
                anchor="w").grid(row=0, column=0, sticky="w", pady=(0, 5))
        self.entry_id = ttk.Entry(field_frame, font=self.label_font, width=30)
        self.entry_id.grid(row=1, column=0, pady=(0, 10))

        # Password
        tk.Label(field_frame, 
                text="Password:", 
                font=self.label_font, 
                bg=self.bg_color, 
                anchor="w").grid(row=2, column=0, sticky="w", pady=(0, 5))
        self.entry_pass = ttk.Entry(field_frame, show="•", font=self.label_font, width=30)
        self.entry_pass.grid(row=3, column=0, pady=(0, 10))

        # PC Number
        tk.Label(field_frame, 
                text="PC Number:", 
                font=self.label_font, 
                bg=self.bg_color, 
                anchor="w").grid(row=4, column=0, sticky="w", pady=(0, 5))
        self.entry_pc = ttk.Entry(field_frame, font=self.label_font, width=30)
        self.entry_pc.grid(row=5, column=0, pady=(0, 20))

        # Buttons
        button_frame = tk.Frame(main_frame, bg=self.bg_color)
        button_frame.pack(pady=10)

        style = ttk.Style()
        style.configure('TButton', font=self.button_font, padding=6)
        style.configure('Success.TButton', background=self.success_color, foreground='white')
        style.configure('Danger.TButton', background=self.danger_color, foreground='white')
        style.configure('Warning.TButton', background=self.warning_color, foreground='white')

        self.login_button = ttk.Button(button_frame, 
                                    text="Login", 
                                    command=self.login, 
                                    style='Success.TButton')
        self.login_button.pack(side=tk.LEFT, padx=5)

        self.logout_button = ttk.Button(button_frame, 
                                     text="Logout", 
                                     command=self.logout, 
                                     style='Danger.TButton')
        self.logout_button.pack(side=tk.LEFT, padx=5)

        # Help Button
        self.help_button = ttk.Button(button_frame,
                                    text="Help",
                                    command=self.show_help,
                                    style='Warning.TButton')
        self.help_button.pack(side=tk.LEFT, padx=5)

        # Status Label
        self.status_label = tk.Label(main_frame, 
                                   text="Not logged in", 
                                   font=self.label_font, 
                                   bg=self.bg_color,
                                   fg="gray")
        self.status_label.pack(pady=(10, 0))

        # Activity Monitor Label
        self.activity_label = tk.Label(main_frame,
                                     text="Monitoring: OFF",
                                     font=self.label_font,
                                     bg=self.bg_color,
                                     fg="gray")
        self.activity_label.pack(pady=(5, 0))

        # Footer
        footer_frame = tk.Frame(self.root, bg=self.bg_color, pady=10)
        footer_frame.pack(fill=tk.X)

        tk.Label(footer_frame, 
                text="© 2023 Computer Lab Monitoring System | v1.2.0", 
                font=("Helvetica", 8), 
                bg=self.bg_color, 
                fg="gray").pack()

        # Focus on first field when app starts
        self.entry_id.focus()

    def show_help(self):
        """Show help information"""
        help_text = """
        Computer Lab Monitoring System Help:
        
        1. Login with your student credentials
        2. Enter the PC number you're using
        3. The system will automatically monitor:
           - Running applications
           - Visited websites
           - System resources
        4. Click Logout when finished
        
        For technical support, contact your lab administrator.
        """
        messagebox.showinfo("Help", help_text.strip())

    def login(self):
        """Handle student login"""
        if not is_internet_available():
            messagebox.showerror("Connection Error", "No internet connection detected. Please check your network.")
            return

        self.student_id = self.entry_id.get().strip()
        password = self.entry_pass.get().strip()
        self.pc_number = self.entry_pc.get().strip()

        if not self.student_id or not password or not self.pc_number:
            messagebox.showerror("Error", "All fields are required.")
            return

        if self.login_attempts >= MAX_LOGIN_ATTEMPTS:
            messagebox.showerror("Error", "Too many failed attempts. Please contact administrator.")
            return

        try:
            self.login_button.config(state=tk.DISABLED, text="Logging in...")
            self.root.update()
            
            login_data = {
                "student_id": self.student_id,
                "password": password,
                "pc_number": self.pc_number
            }
            
            write_log(f"Login attempt: {self.student_id} on PC {self.pc_number}")

            res = requests.post(
                API_URL + "student_login.php",
                json=login_data,
                headers={'Content-Type': 'application/json'},
                timeout=10
            )
            
            write_log(f"Login response: {res.status_code} - {res.text}")

            try:
                response = res.json()
            except json.JSONDecodeError:
                write_log("Invalid JSON response from server")
                messagebox.showerror("Error", "Invalid server response. Please try again.")
                return

            if response.get('status') == 'success':
                messagebox.showinfo("Success", response['message'])
                self.entry_pass.delete(0, tk.END)
                self.logged_in = True
                self.login_attempts = 0
                self.status_label.config(text=f"Logged in as {self.student_id}", fg="green")
                self.activity_label.config(text="Monitoring: ACTIVE", fg=self.success_color)
                self.start_activity_monitoring()
                write_log(f"Successful login: {self.student_id}")
            else:
                self.login_attempts += 1
                message = response.get('message', 'Login failed. Please try again.')
                messagebox.showerror("Login Failed", message)
                write_log(f"Failed login attempt {self.login_attempts}: {message}")

        except requests.exceptions.RequestException as e:
            error_msg = f"Could not connect to server.\n\nDetails:\n{e}"
            write_log(f"Connection error: {error_msg}")
            messagebox.showerror("Connection Error", error_msg)
        except Exception as e:
            error_msg = f"An unexpected error occurred:\n{e}"
            write_log(f"Unexpected error: {error_msg}")
            messagebox.showerror("Error", error_msg)
        finally:
            self.login_button.config(state=tk.NORMAL, text="Login")

    def start_activity_monitoring(self):
        """Start threads to monitor student activities"""
        write_log("Starting activity monitoring threads")
        
        self.activity_thread = threading.Thread(
            target=self.monitor_activities,
            daemon=True
        )
        self.activity_thread.start()
        
        self.url_monitor_thread = threading.Thread(
            target=self.monitor_urls,
            daemon=True
        )
        self.url_monitor_thread.start()

    def log_activity(self, activity_type, data):
        """Helper method to log activities with error handling"""
        try:
            write_log(f"Logging activity: {activity_type} - {str(data)[:100]}...")
            
            payload = {
                "student_id": self.student_id,
                "pc_number": self.pc_number,
                "activity_type": activity_type,
                "data": data,
                "timestamp": datetime.now().isoformat()
            }
            
            response = requests.post(
                API_URL + "log_activity.php",
                json=payload,
                headers={'Content-Type': 'application/json'},
                timeout=10
            )
            
            write_log(f"Activity log response: {response.status_code} - {response.text[:200]}")

            try:
                return response.json()
            except json.JSONDecodeError:
                return {"status": "error", "message": "Invalid JSON response"}

        except requests.exceptions.RequestException as e:
            write_log(f"Network error logging activity: {str(e)}")
            return {"status": "error", "message": str(e)}
        except Exception as e:
            write_log(f"Error logging activity: {str(e)}")
            return {"status": "error", "message": str(e)}

    def monitor_activities(self):
        """Send periodic activity reports to server"""
        while self.logged_in:
            try:
                # Get system information
                sys_info = {
                    "cpu_percent": psutil.cpu_percent(),
                    "memory_percent": psutil.virtual_memory().percent,
                    "disk_usage": psutil.disk_usage('/').percent,
                    "running_apps": self.get_running_apps(),
                    "timestamp": datetime.now().isoformat()
                }
                
                # Only send if there are changes
                if sys_info != self.last_activity:
                    result = self.log_activity("system_status", sys_info)
                    if result.get('status') != 'success':
                        write_log(f"Failed to log system status: {result.get('message', 'Unknown error')}")
                    else:
                        self.last_activity = sys_info
                
            except Exception as e:
                write_log(f"Activity monitoring error: {str(e)}")
            
            time.sleep(ACTIVITY_INTERVAL)

    def get_running_apps(self):
        """Get list of running applications"""
        apps = set()
        for proc in psutil.process_iter(['name', 'exe', 'username']):
            try:
                apps.add(proc.info['name'])
            except (psutil.NoSuchProcess, psutil.AccessDenied):
                continue
        return list(apps)

    def monitor_urls(self):
        """Monitor browser URLs being visited"""
        while self.logged_in:
            try:
                current_urls = self.get_browser_urls()
                new_urls = current_urls - self.last_urls
                
                if new_urls:
                    write_log(f"New URLs detected: {new_urls}")
                    for url in new_urls:
                        result = self.log_activity("url_visited", url)
                        if result.get('status') != 'success':
                            write_log(f"Failed to log URL: {result.get('message', 'Unknown error')}")
                    
                    self.last_urls = current_urls
                
            except Exception as e:
                write_log(f"URL monitoring error: {str(e)}")
            
            time.sleep(URL_MONITOR_INTERVAL)

    def get_browser_urls(self):
        """Get URLs from browser processes using multiple methods"""
        urls = set()
        
        # Method 1: Check browser command lines
        browsers = ['chrome', 'firefox', 'msedge', 'opera', 'brave', 'iexplore', 'safari']
        for proc in psutil.process_iter(['name', 'cmdline']):
            try:
                proc_name = proc.info['name'].lower()
                if any(browser in proc_name for browser in browsers) and proc.info['cmdline']:
                    for arg in proc.info['cmdline']:
                        if arg.startswith(('http://', 'https://')):
                            parsed = urlparse(arg)
                            if parsed.netloc:
                                clean_url = f"{parsed.scheme}://{parsed.netloc}{parsed.path}"
                                urls.add(clean_url)
            except (psutil.NoSuchProcess, psutil.AccessDenied):
                continue
        
        # Method 2: Check network connections
        try:
            connections = psutil.net_connections(kind='inet')
            for conn in connections:
                if conn.status == 'ESTABLISHED' and conn.raddr:
                    ip, port = conn.raddr
                    if port in [80, 443, 8080, 8443]:  # Common web ports
                        try:
                            domain = socket.gethostbyaddr(ip)[0]
                            if domain and not domain.endswith('.local'):
                                scheme = 'https' if port in [443, 8443] else 'http'
                                urls.add(f"{scheme}://{domain}")
                        except (socket.herror, socket.gaierror):
                            pass
        except Exception as e:
            write_log(f"Network connection check error: {str(e)}")
        
        return urls

    def logout(self):
        """Handle student logout"""
        if not self.logged_in:
            messagebox.showerror("Error", "Not currently logged in")
            return

        try:
            self.logout_button.config(state=tk.DISABLED, text="Logging out...")
            self.root.update()
            
            # Stop monitoring threads
            self.logged_in = False
            if self.activity_thread:
                self.activity_thread.join(timeout=1)
            if self.url_monitor_thread:
                self.url_monitor_thread.join(timeout=1)
            
            # Send logout request
            logout_data = {"pc_number": self.pc_number}
            write_log(f"Sending logout request: {logout_data}")
            
            res = requests.post(
                API_URL + "student_logout.php",
                json=logout_data,
                headers={'Content-Type': 'application/json'},
                timeout=10
            )
            
            write_log(f"Logout response: {res.status_code} - {res.text}")

            try:
                response = res.json()
            except json.JSONDecodeError:
                messagebox.showerror("Error", "Invalid server response")
                return

            if response.get('status') == 'success':
                messagebox.showinfo("Success", response['message'])
                self.student_id = ""
                self.pc_number = ""
                self.last_urls = set()
                self.last_activity = {}
                self.status_label.config(text="Not logged in", fg="gray")
                self.activity_label.config(text="Monitoring: OFF", fg="gray")
                write_log(f"Successful logout from PC {self.pc_number}")
            else:
                messagebox.showerror("Logout Failed", response.get('message', 'Logout failed'))

        except requests.exceptions.RequestException as e:
            error_msg = f"Could not connect to server.\n\nDetails:\n{e}"
            write_log(f"Logout connection error: {error_msg}")
            messagebox.showerror("Connection Error", error_msg)
        except Exception as e:
            error_msg = f"An unexpected error occurred:\n{e}"
            write_log(f"Logout unexpected error: {error_msg}")
            messagebox.showerror("Error", error_msg)
        finally:
            self.logout_button.config(state=tk.NORMAL, text="Logout")

    def on_closing(self):
        """Handle window closing event"""
        if self.logged_in:
            if messagebox.askokcancel("Quit", "You are currently logged in. Logout before quitting?"):
                self.logout()
        self.root.destroy()

if __name__ == "__main__":
    root = tk.Tk()
    app = StudentApp(root)
    root.protocol("WM_DELETE_WINDOW", app.on_closing)
    root.mainloop()