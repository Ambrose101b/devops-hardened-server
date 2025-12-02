# 🛡️ Project 1: The Hardened Web Server

**DevOps Zero-to-Hero: Week 1 Capstone**

## 🚩 Project Overview
This project demonstrates the manual provisioning and security hardening of a Linux server. The goal was to deploy a web application while minimizing the attack surface by configuring firewalls and securing remote access protocols.

## 🔧 Technical Implementation
* **OS:** Ubuntu Server 22.04 LTS
* **Web Server:** Nginx (Reverse Proxy/Web Server)
* **Security:**
    * **UFW (Uncomplicated Firewall):** Configured to strict allow-list mode (Ports 22 & 80 only).
    * **SSH Hardening:** `Root` login explicitly disabled in `/etc/ssh/sshd_config` to mitigate brute-force attacks.

## 🚀 Deployment Instructions
This repository includes a `setup.sh` script that automates the entire provisioning process.

1.  **Clone the repo:**
    ```bash
    git clone [https://github.com/](https://github.com/)[YOUR_USERNAME]/hardened-server.git
    ```
2.  **Run the script:**
    ```bash
    cd hardened-server
    sudo chmod +x setup.sh
    sudo ./setup.sh
    ```

## 📸 Verification
*(See screenshot.png in this repository)*

## 🧠 Key Learnings
* Linux File Hierarchy (`/var`, `/etc`).
* Service Management (`systemctl`).
* Network Security basics (Ports, IP, Firewalls).