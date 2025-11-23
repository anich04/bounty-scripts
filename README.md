# 🔍 Bug Bounty Automation Framework  
### A modular reconnaissance & vulnerability scanning toolkit (Kali Linux)

This project is a **complete bug bounty automation framework** designed to automate reconnaissance, crawling, fuzzing, port scanning, and vulnerability discovery across web targets.

It demonstrates:
- Advanced **Bash scripting**  
- Real **bug bounty methodology**  
- Automation of professional pentesting workflows  
- Deep toolchain knowledge (Subfinder, Amass, Nmap, Nuclei, FFUF, Katana, etc.)
- Linux + offensive security automation skills  

---

## 🚀 Features

### 🔸 Automated Recon
- Subfinder, Amass, Findomain  
- HTTPX host checking  
- Wayback + GAU URL harvesting  
- ParamSpider discovery  

### 🔸 Deep Web Crawling
- Katana (depth 5)  
- Hakrawler crawling  

### 🔸 Port & Service Scanning
- Naabu full port scan  
- Nmap service fingerprinting  
- Nikto banner/vuln scan  

### 🔸 Fuzzing & Hidden Content
- Dirsearch  
- FFUF (recursive, tuned)  

### 🔸 Vulnerability Scanning
- Nuclei (all templates)  
- Dalfox XSS scan  
- XSStrike  

### 🔸 API Testing
- Kiterunner endpoint fuzzing  

### 🔸 SQLi Detection
- SQLMap safe detection mode  

---

## 🧩 Project Structure
```
bounty-scripts/
├── install_tools.sh
├── scripts/
│   ├── recon.sh
│   ├── crawl.sh
│   ├── scan.sh
│   ├── fuzz.sh
│   ├── vuln_scan.sh
│   ├── api_scan.sh
│   └── sql_test.sh
└── examples/
    └── example-workflow.md
```

---

## 🔧 Installation
```bash
sudo chmod +x install_tools.sh
sudo ./install_tools.sh
chmod +x scripts/*.sh
```

---

## 🛠️ Usage
```bash
./scripts/recon.sh example.com
./scripts/crawl.sh example.com
./scripts/scan.sh example.com
./scripts/fuzz.sh example.com
./scripts/vuln_scan.sh example.com /root/recon-output/example.com/crawl/all-urls.txt
./scripts/sql_test.sh "https://example.com/page.php?id=1"
```

---

## 🧠 Skills Demonstrated
- Bash automation  
- Offensive security engineering  
- Recon & vuln scanning  
- Pipeline design  
- Tool integration & workflow automation  
- Real-world bug bounty methodology  

---

## ⚠️ Legal Notice
Use **only** on systems you own or have written permission to test.
