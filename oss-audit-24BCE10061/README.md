# The Open Source Audit (OSS NGMC Capstone)

**Student**: Shreyash Neeraj  
**Registration Number**: 24BCE10061  
**Course**: Open Source Software (Unit Coverage 1–5)  
**Chosen Software**: Apache HTTP Server (package: `httpd`)  

This repository contains **five Bash shell scripts** for the “Open Source Audit” project. Each script is written to run on a real Linux system (Fedora/RPM-first, but compatible with Debian-based systems when applicable).

## Requirements

- Linux system with `bash`
- Common utilities: `uname`, `uptime`, `date`, `grep`, `awk`, `cut`, `du`, `tail`
- For Script 2 (package inspection):
  - Fedora/RHEL: `rpm`
  - Debian/Ubuntu: `dpkg-query` (optional `apt-cache` for extra info)

## Scripts

- **Script 1 — System Identity Report**: `script1_system_identity.sh`  
  Prints distro name, kernel version, current user + home directory, uptime, date/time, and a Linux license note.

- **Script 2 — FOSS Package Inspector**: `script2_foss_package_inspector.sh`  
  Checks if a package is installed, prints version/license/summary info, and prints a 1-line philosophy note using a `case` statement.

- **Script 3 — Disk and Permission Auditor**: `script3_disk_and_permission_auditor.sh`  
  Audits key directories (`/etc`, `/var/log`, etc.) for size and permissions, then checks a likely config directory for the chosen software.

- **Script 4 — Log File Analyzer**: `script4_log_file_analyzer.sh`  
  Reads a log file line-by-line, counts keyword matches, retries if the file is empty, and prints the last 5 matching lines.

- **Script 5 — Open Source Manifesto Generator**: `script5_manifesto_generator.sh`  
  Asks three questions interactively, generates a personalized manifesto paragraph, and saves it to `manifesto_<username>.txt`.

## How to run

From the repository folder:

```bash
chmod +x ./*.sh
```

### Script 1

```bash
./script1_system_identity.sh
```

### Script 2

Fedora example:

```bash
./script2_foss_package_inspector.sh httpd
```

### Script 3

```bash
./script3_disk_and_permission_auditor.sh httpd
```

### Script 4

Example (Fedora often uses systemd journal, but some logs still exist):

```bash
sudo ./script4_log_file_analyzer.sh /var/log/messages error
```

If `/var/log/messages` doesn’t exist on your system, try one of these:

```bash
sudo ./script4_log_file_analyzer.sh /var/log/secure failed
sudo ./script4_log_file_analyzer.sh /var/log/dnf.log error
```

### Script 5

```bash
./script5_manifesto_generator.sh
```

## Notes for submission

- Take a screenshot of each script running.
- Include the code + explanation paragraph for each script in your report PDF.
- If you chose a different software from the list, update:
  - The `Chosen Software` line above
  - The default package argument you pass to Script 2/3
  - The `case` mappings in Script 2/3 (optional but recommended)

