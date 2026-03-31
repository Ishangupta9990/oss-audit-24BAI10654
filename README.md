# OSS Audit — 24BAI10654

**Course:** Open Source Software
**Student Name:** Ishan Gupta
**Registration Number:** 24BAI10654
**Chosen Software:** Git
**License:** GNU General Public License v2 (GPL-2.0)

---

## Repository Structure

```
oss-audit-24BAI10654/
├── OSS_Capstone_Report.docx
├── README.md
├── script1_system_identity.sh
├── script2_package_inspector.sh
├── script3_disk_auditor.sh
├── script4_log_analyzer.sh
└── script5_manifesto_generator.sh
```

---

## Chosen Software — Git

Git is a free and open-source distributed version control system created by Linus Torvalds in 2005. It was built after BitMover revoked the free license for BitKeeper — the tool the Linux kernel project had been using — and Torvalds refused to accept dependence on proprietary infrastructure. He wrote Git in approximately ten days and released it under the GPL v2, ensuring it could never be taken away. Today, Git is used by an estimated 94% of professional developers worldwide and powers every major code hosting platform including GitHub, GitLab, and Bitbucket.

---

## Dependencies

All scripts require a Linux environment (Ubuntu, Debian, Fedora, RHEL, or any standard distribution).

| Dependency | Purpose | Install Command |
|---|---|---|
| `bash` | Shell interpreter for all scripts | Pre-installed on all Linux systems |
| `git` | Required for Script 2's package check and version output | `sudo apt install git` / `sudo dnf install git` |
| `coreutils` | Provides `uname`, `whoami`, `uptime`, `date`, `du`, `cut` | Pre-installed on all Linux systems |
| `util-linux` | Provides `uptime -p` (human-readable uptime) | Pre-installed on all Linux systems |
| `dpkg` or `rpm` | Package inspection in Script 2 | Pre-installed on Debian/Ubuntu or RHEL/Fedora respectively |

No additional installations are required beyond a standard Linux system with Git installed.

---

## Scripts — Description and Usage

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a formatted welcome screen for the Linux system. Prints the distribution name, kernel version, logged-in user and home directory, system uptime, current date and time, and the open-source license covering the OS (GPL v2). Demonstrates variables, command substitution with `$()`, and `echo`-based output formatting.

**To run:**
```bash
chmod +x script1_system_identity.sh
./script1_system_identity.sh
```

**Expected output:** A formatted identity panel showing system info and license message.

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether `git` is installed on the system, prints its version and maintainer information, and uses a `case` statement to display a philosophy note about the package. Handles both Debian/Ubuntu (`dpkg`) and RHEL/Fedora (`rpm`) systems automatically.

**To run:**
```bash
chmod +x script2_package_inspector.sh
./script2_package_inspector.sh
```

**Expected output:** Installation status of `git`, version details, and a one-paragraph philosophy note about Git's origin.

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_auditor.sh`

Loops through a predefined list of important Linux directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/usr/share`, `/var`) using a `for` loop and reports the permissions, owner, group, and disk size of each. A second section specifically audits Git-related paths on the system.

**To run:**
```bash
chmod +x script3_disk_auditor.sh
./script3_disk_auditor.sh
```

**Expected output:** A table of directories with their permissions, ownership, and sizes, followed by a Git-specific path audit.

> **Note:** Some directories (e.g. `/var/log`) may show permission errors for size calculation unless run with `sudo`. The script handles this gracefully.

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line using a `while IFS= read -r` loop, counts how many lines contain a given keyword (case-insensitive), and prints the last 5 matching lines. Accepts the log file path and keyword as command-line arguments. Includes a do-while style retry loop that waits and retries if the file is found to be empty.

**To run:**
```bash
chmod +x script4_log_analyzer.sh

# Basic usage — search for 'error' (default keyword)
./script4_log_analyzer.sh /var/log/syslog

# Custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On RHEL/Fedora (syslog may be at a different path)
./script4_log_analyzer.sh /var/log/messages error
```

**Expected output:** Total count of matching lines and the last 5 matches printed to the terminal.

> **Note:** Reading `/var/log/syslog` may require `sudo` on some systems:
> ```bash
> sudo ./script4_log_analyzer.sh /var/log/syslog
> ```

If no system log file is available, create a test file first:
```bash
echo -e "INFO start\nERROR disk full\nWARNING low memory\nERROR timeout" > test.log
./script4_log_analyzer.sh test.log error
```

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

Interactively asks the user three questions, then composes a personalised open-source philosophy statement using their answers and saves it to a `.txt` file named `manifesto_<username>.txt`. Demonstrates `read` for user input, input validation, string building with `echo >>`, file creation, the `date` command, and the `alias` feature.

**To run:**
```bash
chmod +x script5_manifesto_generator.sh
./script5_manifesto_generator.sh
```

**Expected output:** Three prompts for input, followed by the generated manifesto printed to the terminal and saved to `manifesto_<yourusername>.txt` in the current directory.

---

## Running All Scripts at Once

Make all scripts executable in one step:

```bash
chmod +x script1_system_identity.sh \
         script2_package_inspector.sh \
         script3_disk_auditor.sh \
         script4_log_analyzer.sh \
         script5_manifesto_generator.sh
```

Then run each in sequence:

```bash
./script1_system_identity.sh
./script2_package_inspector.sh
./script3_disk_auditor.sh
./script4_log_analyzer.sh /var/log/syslog error
./script5_manifesto_generator.sh
```

---

## Notes

- All scripts were written and tested on Ubuntu 24.04 LTS.
- Scripts are compatible with `bash` version 4.0 and above. Run `bash --version` to check.
- Scripts must be run on a real Linux system. Use WSL2 if on Windows.
- Script 4 requires an existing log file path as an argument — see the test file tip above if needed.

---

*Open Source Software Capstone Project | VIT | 2024–25*
