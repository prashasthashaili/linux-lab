# Open Source Software Audit - OS Project

## Student Information
* **Name:** Prashastha Shaili
* **Roll Number:** 24BSA10204
* **University:** VIT Bhopal University

---

## Chosen Software for Audit
**Software Name:** Linux Kernel (Subsystem Audit)
**Description:** This project performs a technical audit of the Linux Kernel, focusing on the ring buffer, kernel modules, memory management, and system call monitoring.

---

## Description of Scripts
1.  **analyzer.sh**: Scans the Kernel Ring Buffer (`dmesg`) for critical hardware or software errors.
2.  **audit.sh**: Checks the status of the Linux Audit Framework and lists active kernel audit rules.
3.  **auditor.sh**: Monitors kernel-level performance metrics including Load Average and Context Switches from `/proc`.
4.  **inspector.sh**: Lists all currently loaded Kernel Modules (`lsmod`) and identifies their memory footprint.
5.  **manifesto.sh**: Audits the `/boot` directory to verify the presence of the Kernel Image (vmlinuz) and System Map.

---

## Step-by-Step Instructions to Run
1. **Navigate to the directory:**
   `cd oss-audit-24BSA10204`
2. **Give execution permissions:**
   `chmod +x *.sh`
3. **Run the Audit Suite:**
   * `./analyzer.sh` (Kernel Log Analysis)
   * `./audit.sh` (Audit System Status)
   * `./auditor.sh` (Resource Monitoring)
   * `./inspector.sh` (Kernel Module Inspection)
   * `./manifesto.sh` (Boot Directory Audit)

---
## Dependencies
* Bash Shell
* kmod (for lsmod)
* auditd (optional)
* Root/Sudo privileges (required for dmesg and /boot access)

