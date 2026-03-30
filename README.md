# The Open Source Audit — Mozilla Firefox

**Student Name:** Niveditha V A
**Registration Number:** 24BCY10011
**Chosen Software:** Mozilla Firefox
**Course:** Open Source Software (OSS NGMC)
**Slot:** A24
**Date of Submission:** 30/03/2026

---

## About This Project

This repository is part of the OSS Capstone Project for the Open Source Software course at VIT. The project conducts a structured audit of Mozilla Firefox — one of the most significant open source projects in the history of the web.

The audit covers Firefox's origin story, its Mozilla Public License 2.0, the ethics of open source, its Linux footprint, its place in the FOSS ecosystem, and a comparison against its closest proprietary alternative, Google Chrome.

Alongside the written report, five shell scripts demonstrate practical Linux skills including system inspection, package checking, disk auditing, log analysis, and interactive input handling.

---

## Repository Structure
```
oss-audit-24BCY10011/
├── script1.sh        # System Identity Report
├── script2.sh        # FOSS Package Inspector
├── script3.sh        # Disk and Permission Auditor
├── script4.sh        # Log File Analyzer
├── script5.sh        # Open Source Manifesto Generator
└── README.md         # This file
```

---

## Scripts

### Script 1 — System Identity Report
Displays a welcome screen showing the Linux distribution name, kernel version, currently logged-in user, home directory, system uptime, current date and time, and the open source license that covers the OS.

**Concepts used:** variables, echo, command substitution `$()`, `/etc/os-release` parsing, basic output formatting

**Run:**
```bash
bash script1.sh
```

### Script 2 — FOSS Package Inspector
Checks whether Firefox is installed on the system using either `rpm` (Fedora/RHEL) or `dpkg` (Debian/Ubuntu), prints package details including version and license, and uses a `case` statement to display a philosophy note about the package.

**Concepts used:** if-then-else, case statement, `rpm -qi` / `dpkg -s`, pipe with grep, `command -v` for package manager detection

**Run:**
```bash
bash script2.sh
```

### Script 3 — Disk and Permission Auditor
Loops through a list of important system directories and reports the permissions, owner, group, and size of each. Also checks and reports on Firefox's personal config directory.

**Concepts used:** for loop, arrays, `ls -ld`, `du -sh`, `awk`, `printf` for formatted output

**Run:**
```bash
bash script3.sh
```

### Script 4 — Log File Analyzer
Reads a log file line by line, counts how many lines contain a given keyword, and prints the last 5 matching lines. Includes a retry loop that prompts for a new file path if the specified file is not found.

**Concepts used:** while-read loop, if-then, counter variables, command-line arguments, `grep -i`, `tail`, do-while style retry logic

**Run:**
```bash
bash script4.sh /var/log/syslog error
```
Replace `/var/log/syslog` with `/var/log/messages` if you are on a Fedora/RHEL system.

### Script 5 — Open Source Manifesto Generator
Asks the user three interactive questions, then composes a personalised open source philosophy statement using their answers and saves it to a `.txt` file named after the current user.

**Concepts used:** `read` for interactive input, string concatenation, writing to a file with `>` and `>>`, `date` command, alias concept demonstrated via comment

**Run:**
```bash
bash script5.sh
```

---

## How to Run All Scripts
```bash
chmod +x script*.sh
bash script1.sh
bash script2.sh
bash script3.sh
bash script4.sh /var/log/syslog error
bash script5.sh
```

---

## Dependencies

| Dependency | Purpose | Pre-installed? |
|---|---|---|
| Bash | Required to run all scripts | Yes — all Linux systems |
| `rpm` or `dpkg` | Package inspection in Script 2 | Yes — depends on distro |
| `du`, `ls`, `awk` | Disk auditing in Script 3 | Yes — all Linux systems |
| `grep`, `tail` | Log analysis in Script 4 | Yes — all Linux systems |
| `/var/log/syslog` or `/var/log/messages` | Input log file for Script 4 | Yes — system log file |

No external installations required. All scripts run on a standard Linux system with Bash.

---

*Submitted as part of the OSS NGMC Capstone Project — VIT*
