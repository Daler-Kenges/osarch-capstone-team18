# BUILD-LOG 

2026-12-12: repo structure created


2026-12-12 (Shakhzoda): drafted README.md, architecture.md, and decisions.md for Milestone 1

2026-12-13 (Daler):

## 2026-12-13 — Milestone 1: two-node network
- Created `tf-linux-server` (Ubuntu Server 26.04.1 LTS, 2 GB RAM, 2 CPUs, 25 GB)
  and the Windows 11 VM (4 GB RAM, 4 CPUs, 60 GB) in Oracle VirtualBox.
- Network: Adapter 1 NAT (internet), Adapter 2 Host-only `vboxnet0`
  (192.168.56.0/24). Static IPs: Windows 192.168.56.10, Ubuntu 192.168.56.20
  (netplan).
- Issue: Ubuntu installer hung at the kernel step and again on first boot
  (cloud-init waiting for network with the cable disconnected). Fixed by
  retrying with 2 CPUs / VMSVGA / EFI off and reconnecting the adapter.
- Issue: Windows blocks inbound ping by default. Added a firewall rule
  allowing ICMPv4-In.
- Result: ping succeeds in both directions (0% loss). Host manages the
  Linux node over SSH.
- Evidence: `evidence/ping-win-to-linux.png`, `evidence/ping-linux-to-win.png`
