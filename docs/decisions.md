# Architectural Decisions Log
## Decision 1: Virtualization Platform — Oracle VirtualBox
**Options Considered:**
1) Oracle VirtualBox (local hypervisor)
2) VMware Workstation / Fusion (local hypervisor)
3) Cloud VMs such as AWS EC2 or Google Cloud
- **Chosen Option:** Oracle VirtualBox
- **Reasoning:** VirtualBox is completely free (0 KZT), works across different host operating systems, and runs entirely locally. This guarantees that both nodes can be demonstrated live during the 25-minute defence without relying on internet access or cloud billing.
- **Pros & Cons:**
- *Pros:* Free and open-source, easy to snapshot before testing faults, straightforward Host-Only/Internal networking between VMs, easy for another team to replicate in the swap test.
- *Cons:* Consumes local host RAM and CPU; slightly slower graphics performance compared to paid hypervisors.
## Decision 2: Linux Distribution — Ubuntu
**Options Considered:**
1) Ubuntu (LTS)
2) Debian Stable
3) Rocky Linux / AlmaLinux
- **Chosen Option:** Ubuntu
- **Reasoning:** Ubuntu provides a stable base with extensive documentation and out-of-the-box package availability (apt) for tools we will need later (such as openssh-server, rsyslog, and cron for scheduled jobs). It also lowers the barrier for both team members to read, troubleshoot, and maintain scripts.
- **Pros & Cons:**
- *Pros:* Large community and clear documentation, fast package setup, predictable configuration for log collection and automation.
- *Cons:* Slightly larger default footprint than a minimal Debian install, though negligible for a two-VM lab setup.

## Decision 3: Hardware Standard (KZT, checked 2026-12-24)

### Tier 1 — Office Laptops (9 units)
- **Considered:** Asus ExpertBook P1 P1503CVA (605,659 KZT, AplTech.kz, Win 11 Pro) vs. HP OmniBook 3 14-hy0089ci (526,990 KZT, Sulpak.kz, Win 11 Home).
- **Chose:** Asus ExpertBook P1 P1503CVA (`90NX0881-M03180`).
- **Why:** Pre-installed Windows 11 Pro supports BitLocker and centralized management needed for fintech compliance/support teams.
- **Cost/Trade-offs:** 605,659 KZT/unit (5,450,931 KZT total). Costs ~78,669 KZT more per laptop than Win 11 Home alternatives, but avoids separate OS upgrade licenses.

### Tier 2 — Developer Workstations (6 units)
- **Considered:** Lenovo Yoga Slim 7 14IPH11 (1,106,990 KZT, Sulpak.kz, 32 GB / 2 TB SSD) vs. Asus ProArt P16 (2,151,990 KZT, Sulpak.kz, 32 GB / 1 TB SSD, RTX 5070).
- **Chose:** Lenovo Yoga Slim 7 14IPH11 (`83QM00A9RK`).
- **Why:** 32 GB RAM and 2 TB SSD cover local VMs, containers, and IDEs without overpaying for a discrete RTX 5070 GPU.
- **Cost/Trade-offs:** 1,106,990 KZT/unit (6,641,940 KZT total). Saves ~1,045,000 KZT per developer; trade-off is Windows 11 Home (upgrade or Linux dual-boot recommended).

### Tier 3 — Central Server (1 unit)
- **Considered:** Dell PowerEdge T150 Tower (600,852 KZT, AplTech.kz, on order), Supermicro GS5A-754K (884,800 KZT, AplTech.kz, available), Dell PowerEdge T130 REF (260,217 KZT, Servers KZ, 4 GB RAM).
- **Chose:** Dell PowerEdge T150 Tower (`210-BBSX_`).
- **Why:** ECC memory, hardware RAID (PERC H345), and iDRAC9 remote management ensure reliable 24/7 audit-log collection; 4 GB RAM on the refurbished T130 is insufficient.
- **Cost/Trade-offs:** 600,852 KZT. Currently on order (Supermicro at 884,800 KZT is the fallback for immediate delivery); adding a second 1 TB HDD for RAID 1 mirroring is recommended.
