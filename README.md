# oss-audit-24bai10602

**Student:** Vershita Pandey  
**Roll Number:** 24BAI10602  
**Course:** Open Source Software (CSE0002) — NGMC, VIT Bhopal  
**Chosen Software:** Git (GNU General Public License v2)  

---

## About This Project

This repository contains the shell scripts for the **Open Source Audit** capstone project. The audit examines **Git** — the distributed version control system created by Linus Torvalds in 2005 — through the lens of open-source philosophy, Linux integration, and practical shell scripting.

---

## Repository Structure

```
oss-audit-24bai10602/
├── script1_system_identity.sh       # Displays system info and OS license
├── script2_package_inspector.sh     # Checks if Git is installed + philosophy note
├── script3_disk_permission_auditor.sh  # Audits key directories and Git config paths
├── script4_log_analyzer.sh          # Analyzes a log file for keyword occurrences
├── script5_manifesto_generator.sh   # Interactively generates an OSS manifesto
└── README.md
```

---

## Scripts Overview

| Script | Name | What It Does |
|--------|------|--------------|
| 1 | System Identity Report | Shows distro, kernel, user, uptime, date, and OS license |
| 2 | FOSS Package Inspector | Checks if `git` is installed, shows version, prints philosophy note |
| 3 | Disk & Permission Auditor | Loops through system directories and Git config paths, reports sizes and permissions |
| 4 | Log File Analyzer | Reads a log file line by line, counts and displays keyword matches |
| 5 | Manifesto Generator | Asks 3 questions interactively, generates and saves a personal OSS statement |

---

## Dependencies

- **OS:** Any Linux system (Ubuntu 20.04+ recommended). These scripts were developed and tested on **WSL2 (Ubuntu)** on Windows 11.
- **Shell:** Bash (pre-installed on all Linux systems)
- **Tools used:** `git`, `uname`, `lsb_release`, `du`, `ls`, `grep`, `awk`, `cut`, `wc`, `date`, `dpkg` / `rpm`

No external packages need to be installed beyond a standard Ubuntu/Debian setup.

---

## Setup Instructions

### Step 1 — Set up Linux (WSL on Windows)

If you are on Windows, install WSL by opening PowerShell as Administrator and running:

```powershell
wsl --install
```

Restart your computer when prompted. After restart, Ubuntu will open automatically. Set a username and password.

### Step 2 — Clone this repository

Open your Linux terminal (WSL or native Linux) and run:

```bash
git clone https://github.com/YOUR_USERNAME/oss-audit-24bai10602.git
cd oss-audit-24bai10602
```

### Step 3 — Make all scripts executable

```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

---

## Running the Scripts

### Script 1 — System Identity Report
```bash
./script1_system_identity.sh
```
Displays your Linux distribution, kernel version, logged-in user, home directory, uptime, and a note about the OS license.

---

### Script 2 — FOSS Package Inspector
```bash
./script2_package_inspector.sh
```
Checks whether `git` is installed on your system, prints its version and package details, and outputs an open-source philosophy note.

---

### Script 3 — Disk and Permission Auditor
```bash
./script3_disk_permission_auditor.sh
```
Loops through `/etc`, `/var/log`, `/home`, `/usr/bin`, and `/tmp`, printing each directory's size and permissions. Also checks Git-specific config file locations.

---

### Script 4 — Log File Analyzer

**Basic usage (uses default log and keyword):**
```bash
./script4_log_analyzer.sh
```

**With a specific log file and keyword:**
```bash
./script4_log_analyzer.sh /var/log/syslog error
./script4_log_analyzer.sh /var/log/dpkg.log installed
```

If no log file is found, the script automatically creates a sample log at `/tmp/sample_git_audit.log` for demonstration.

---

### Script 5 — Open Source Manifesto Generator
```bash
./script5_manifesto_generator.sh
```
You will be prompted to answer three questions. The script then generates a personalised open-source philosophy statement and saves it to `manifesto_<yourusername>.txt` in the current directory.

---

## Notes

- All scripts include inline comments explaining each section.
- Scripts are designed to work on both **Debian/Ubuntu** (using `dpkg`) and **RHEL/Fedora** (using `rpm`) systems.
- Script 4 handles missing log files gracefully with a retry loop and sample log fallback.
- No root/sudo access is required to run any of the scripts.
