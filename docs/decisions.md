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
