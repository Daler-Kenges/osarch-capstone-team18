# Build Log — Tenge Flow Infrastructure (Team 18)

## 2026-12-12 — Repository Structure & Milestone 1 Documentation
- **Author:** Donayeva Shakhzoda & Team 18
- **Repository Initialization:** Created the `osarch-capstone-team18` directory layout (`docs/`, `scripts/`, `evidence/`, `runbooks/`).
- **Milestone 1 Deliverables:** Drafted `README.md`, `docs/architecture.md`, and initial architectural decisions in `docs/decisions.md`.

## 2026-12-13 — VirtualBox Lab Provisioning & Host-Only Networking
- **Author:** Kenges Daler
- **VM Provisioning:** Built the Windows 11 (`win-workstation`) and Ubuntu Server 26.04.1 (`linux-server-tf-capstone`) virtual machines in VirtualBox.
- **Network Configuration:** Configured static IPv4 addressing on a VirtualBox Host-Only network (`192.168.56.10` for Windows; `192.168.56.20` for Ubuntu).
- **Verification:** Verified bidirectional ICMP connectivity between both VMs and saved outputs to `evidence/ping-win-to-linux.txt` and `evidence/ping-linux-to-win.txt`.
- **AI Assistance:** Documented Claude usage in project AI acknowledgments.

## 2026-12-27 — Hardware Standard, KZT Procurement Inventory & Decision 3
- **Author:** Donayeva Shakhzoda
- **Hardware Standard & Inventory:** Created `docs/hardware-standard.md` and `evidence/inventory.csv` covering 16 devices (9 office laptops, 6 developer workstations, 1 central Ubuntu server) with verified KZT pricing (`12,693,723 KZT` total), stock status, and direct vendor links (AplTech.kz, Sulpak.kz, Servers KZ; checked `2026-12-24`).
- **Architecture Decisions:** Added Decision 3 to `docs/decisions.md` using the Considered / Chose / Why / Cost-Trade-offs format, covering OS licensing (Windows 11 Pro vs. Home), developer specs (32 GB RAM / 2 TB SSD without an overpriced GPU), and server reliability (ECC RAM, RAID, iDRAC9).
- **AI Assistance:** Used Gemini for researching current Kazakhstan vendor listings and prices, structuring the CSV/Markdown tables, and drafting decision comparisons.

## 2026-12-27 — Bidirectional SSH & Cross-Platform Employee Onboarding
- **Author:** Kenges Daler
- **SSH & Service Setup:** Installed and enabled Win32-OpenSSH Server (`sshd`) on `win-workstation` (`192.168.56.10`), opened inbound TCP port 22 across all Windows Firewall profiles (`OpenSSH-Server-In-TCP`), configured bidirectional Ed25519 key authentication (`C:\ProgramData\ssh\administrators_authorized_keys` with strict ACLs on Windows; `~/.ssh/authorized_keys` on Ubuntu), and scoped passwordless `sudo` for user/group commands in `/etc/sudoers.d/tengeflow-onboard`.
- **Idempotent Onboarding Scripts:** Implemented and committed `scripts/onboard.ps1` (PowerShell) and `scripts/onboard.sh` (Bash) to create employee accounts and assign them to the `TengeFlow` (Windows) and `tengeflow` (Ubuntu) groups across both VMs from either shell via `-LocalOnly` / `--local-only` remote SSH execution.
- **Verification:** Executed both scripts twice in both directions with employee accounts `alibek` (Windows -> Ubuntu) and `aruzhan` (Ubuntu -> Windows), confirming account/group creation on run 1 and clean `already exists - skipping` idempotency on run 2.
- **Automated VM Inventory:** Added `scripts/inventory.ps1` to collect live `Hostname`, `CPU`, `RAM`, `Disk`, and `OS` specs across both `win-workstation` (`192.168.56.10`) and `linux-server-tf-capstone` (`192.168.56.20`) over SSH into a single CSV (`evidence/vm-inventory.csv` on run).
- **AI Assistance:** Used Gemini to assist with cross-platform script structuring, Win32-OpenSSH service/ACL configuration, PowerShell `ssh-keygen` troubleshooting, inventory automation, and build-log documentation.
