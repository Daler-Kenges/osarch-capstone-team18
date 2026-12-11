# System Architecture — Team 18 (Tenge Flow)

## Overview

Our environment simulates Tenge Flow's workstation and server infrastructure using two virtual machines running locally in **Oracle VirtualBox**:
1) Windows Node — represents an employee workstation where user accounts are provisioned and login events occur.
2) Ubuntu Linux Node — acts as the central server where user accounts are also provisioned, login events from both nodes are collected, and weekly inventory reports are generated.

## Network Diagram (Milestone 1)
```mermaid
flowchart LR
    subgraph HOST["Host Machine (Oracle VirtualBox)"]
        subgraph NET["VirtualBox Shared Network<br/>192.168.56.0/24"]
            WIN["<b>Windows VM</b><br/>Workstation<br/>192.168.56.10"]
            LIN["<b>Ubuntu Linux VM</b><br/>Server / Central Collector<br/>192.168.56.20"]
        end
    end

    WIN -->|"Login event forwarding"| LIN
    WIN <-->|"ICMP ping (connectivity test)"| LIN

    classDef win fill:#dbeafe,stroke:#1d4ed8,color:#0f172a;
    classDef lin fill:#dcfce7,stroke:#15803d,color:#0f172a;
    class WIN win;
    class LIN lin;
```

## Setup Plan

1. Install Oracle VirtualBox on the host machine and create two VMs: Windows and Ubuntu Linux.

2. Connect both VMs to the same VirtualBox network so they receive IP addresses in the same subnet and can reach each other (ping verified in both directions).

3. In later milestones, configure automated onboarding (Bash & PowerShell), centralized login event collection on the Ubuntu node, and a scheduled weekly inventory CSV report.
