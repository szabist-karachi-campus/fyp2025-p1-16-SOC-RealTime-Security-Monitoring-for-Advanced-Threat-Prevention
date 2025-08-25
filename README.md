SOC: Real-time Security Monitoring for Advanced Threat Prevention
A Final Year Project by Khawalid Mehmood (2112309) and Muhammad Abbas Abid (2112316) under the supervision of Dr Shehzad Haroon at SZABIST University, Karachi Campus.

This project implements a scalable, open-source Security Operations Center (SOC) using the Wazuh SIEM platform integrated with the ELK Stack (Elasticsearch, Logstash, Kibana) for real-time monitoring, threat detection, and automated response.

🚀 Project Overview

In today's digital landscape, organizations face an increasing number of sophisticated cyber threats. This project addresses the critical need for an affordable, real-time security monitoring solution by building a fully functional SOC capable of:

Centralized Log Collection: Aggregating security events from network devices, servers, and endpoints.

Advanced Threat Detection: Utilizing signature-based and behavioral analysis to identify anomalies.

Automated Response: Integrating threat intelligence and active response scripts to mitigate threats automatically.

Comprehensive Visibility: Providing intuitive dashboards for security analysts to investigate incidents.

✨ Key Features

Network Device Monitoring: Syslog integration from routers and switches for centralized analysis.

Endpoint Security: Wazuh agents deployed on Windows/Linux systems to monitor for unauthorized logins, file tampering, and malicious process execution.

Custom Correlation Rules: Advanced rules to detect multi-stage attacks like brute force attempts, suspicious USB usage, and data wiping techniques.

Threat Intelligence Integration: Automated enrichment of alerts with data from VirusTotal (file hash analysis) and AbuseIPDB (IP reputation).

Incident Response Automation: Active response scripts to automatically quarantine malicious files or block threatening IP addresses.

Real-World Attack Simulation: Validated detection capabilities against SQLi, XSS, LFI, DoS, Nmap scans, and more using tools like DVWA and GoldenEye.

🏗️ Architecture & Design

The system is built on a multi-tier network architecture, with security events funneled to a central Wazuh server for processing, analysis, and visualization.

Network Topology

![WhatsApp Image 2025-06-26 at 22 29 21_41f64a8a](https://github.com/user-attachments/assets/a6fcd5b9-d772-4294-b417-f6930e4e3df9)

For a detailed view of the network design, including device placement and protocols (HSRP, STP), please refer to the System Design Document in the project report.

SIEM Stack Architecture

Data Collection: Wazuh Agents & Syslog (via Filebeat).

Processing: Wazuh Manager & Logstash for parsing and enrichment.

Storage: Elasticsearch for indexing and storing alerts.

Visualization: Kibana with the Wazuh plugin for SOC dashboards.

🛠️ Installation & Configuration

Prerequisites

Ubuntu 20.04 Server

sudo privileges

Minimum Hardware: 4GB RAM, 2 Core CPU, 50GB Storage

Containers/VirtualBox/VMware/Vagrant for Lab.

Quick Start (Wazuh & ELK Stack)

Install Wazuh Manager

curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | sudo gpg --no-default-keyring --keyring gnupg-ring:/usr/share/keyrings/wazuh.gpg --import && sudo chmod 644 /usr/share/keyrings/wazuh.gpg

echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" | sudo tee -a /etc/apt/sources.list.d/wazuh.list

sudo apt-get update

sudo apt-get install wazuh-manager

sudo systemctl status wazuh-manager

Install Elasticsearch

curl -s https://artifacts.elastic.co/GPG-KEY-elasticsearch | sudo apt-key add -

echo "deb https://artifacts.elastic.co/packages/7.x/apt stable main" | sudo tee /etc/apt/sources.list.d/elastic-7.x.list

sudo apt-get update

sudo apt-get install elasticsearch=7.17.6

sudo systemctl daemon-reload

sudo systemctl enable elasticsearch

sudo systemctl start elasticsearch

Install Kibana

sudo apt-get install kibana=7.17.6

sudo systemctl enable kibana

sudo systemctl start kibana

Install the Wazuh Kibana Plugin

sudo -u kibana /usr/share/kibana/bin/kibana-plugin install https://packages.wazuh.com/4.x/ui/kibana/wazuh_kibana-4.3.10_7.17.6-1.zip

sudo systemctl restart kibana

Deploy Wazuh Agents

On a Windows or Linux endpoint, install the Wazuh agent and point it to your manager's IP address. Packages and instructions can be found in the Wazuh documentation.

For detailed, step-by-step installation and configuration guides, please refer to the official documentation:

Wazuh [https://documentation.wazuh.com/current/index.html]

Elastic Stack [https://www.elastic.co/docs]

🧪 Testing & Simulations

The system's effectiveness was validated by simulating a variety of attacks, including:

Denial-of-Service (DoS): GoldenEye tool.

Network Reconnaissance: Nmap scans.

Web Application Attacks: SQL Injection, XSS, LFI on DVWA.

Endpoint Threats: Malicious file uploads, encoded PowerShell execution, privilege abuse.

All simulations successfully triggered alerts within the Wazuh dashboard, demonstrating robust detection capabilities.

📊 Documentation

The complete project documentation, including proposal, system design, implementation details, simulation reports, and test cases, is available in the repository (FYP_Final_Document.pdf).

👥 Contributors

Khawalid Mehmood (bcsbs2112309@szabist.pk)

Muhammad Abbas Abid (bcsbs2112316@szabist.pk)

📜 License

This project is developed for academic and research purposes at SZABIST University, Karachi.

📞 Contact

For questions regarding this project, please open an issue on this repository or contact the contributors.

Disclaimer: This project is intended for educational and research purposes within a controlled environment.
