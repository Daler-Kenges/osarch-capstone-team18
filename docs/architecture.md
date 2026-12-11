# System Architecture — Team 18 (Tenge Flow)

## Overview

Our environment simulates Tenge Flow's workstation and server infrastructure using two virtual machines running locally in **Oracle VirtualBox**:
1) Windows Node — represents an employee workstation where user accounts are provisioned and login events occur.
2) Ubuntu Linux Node — acts as the central server where user accounts are also provisioned, login events from both nodes are collected, and weekly inventory reports are generated.

## Network Diagram (Milestone 1)
flowchart LR
    Host["Host Machine (Oracle VirtualBox)"] --> Net["VirtualBox Shared Network"]
    Net <-->|"ICMP Ping / Log Forwarding"| Win["Windows VM (Workstation)"]
    Net <-->|"ICMP Ping / Central Collector"| Lin["Ubuntu Linux VM (Server)"]

## Setup Plan

1. Install Oracle VirtualBox on the host machine and create two VMs: Windows and Ubuntu Linux.

2. Connect both VMs to the same VirtualBox network so they receive IP addresses in the same subnet and can reach each other (ping verified in both directions).

3. In later milestones, configure automated onboarding (Bash & PowerShell), centralized login event collection on the Ubuntu node, and a scheduled weekly inventory CSV report.
