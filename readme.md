# 🛡️ Custom YARA Rules & Wazuh SIEM Integration Lab

![Wazuh](https://img.shields.io/badge/SIEM-Wazuh-00A9E0?style=flat-square&logo=wazuh)
![YARA](https://img.shields.io/badge/Detection-YARA%204.6.0-red?style=flat-square)
![Kali Linux](https://img.shields.io/badge/Endpoint-Kali%20Linux-557C94?style=flat-square&logo=kalilinux)
![MITRE ATT&CK](https://img.shields.io/badge/Framework-MITRE%20ATT%26CK-orange?style=flat-square)

An end-to-end automated malware detection lab integrating custom **YARA** pattern-matching rules with **Wazuh File Integrity Monitoring (FIM)** and **Active Response** in a virtualized multi-VM environment.

---

## 🔄 Full Detection Chain

```text
File Drop (/tmp/yara/malware)
   └──► Wazuh FIM (syscheck, realtime="yes")
           └──► Manager Rules 100300 / 100301 Triggered
                   └──► Active Response Executes yara.sh on Endpoint
                           └──► YARA Scans File Against custom_rules.yar
                                   └──► Match Logged to active-responses.log
                                           └──► Custom yara_decoder Parses Fields
                                                   └──► Rule 108001 (Level 12) Alert on Wazuh Dashboard
```

---

## 🖥️ Lab Environment & Architecture

| Component | Configuration / Version | Role |
| :--- | :--- | :--- |
| **Virtualization** | VMware Workstation | Isolated multi-VM lab topology |
| **Wazuh Server (OVA)** | Manager + Indexer + Dashboard | Central SIEM, custom decoders/rules, Active Response trigger |
| **Kali Linux Endpoint** | `Kali-Linux` (Active Agent) | Monitored endpoint running `wazuh-agent`, FIM, and YARA |
| **Detection Stack** | YARA `4.6.0`, `jq 1.8.2`, Bash (`yara.sh`) | Signature scanning, JSON parsing, and local logging |
| **Monitored Path** | `/tmp/yara/malware` (`realtime="yes"`) | Real-time FIM target directory |

---

## 🎯 Custom YARA Rules & Validation Results

Three custom YARA rules were authored in [`rules/custom_rules.yar`](rules/custom_rules.yar) and validated alongside a baseline EICAR PoC and **10 benign control files** (`clean_01.txt` – `clean_10.txt`):

| Test File | Category | Matched YARA Rule | Wazuh Result |
| :--- | :--- | :--- | :--- |
| `eicar_test.txt` | Baseline PoC | `PoC_EICAR_Test` | ✅ Detected (Rule `108001`, Level 12) |
| `test_revshell.sh` | Custom Threat #1 | `Suspicious_Bash_Reverse_Shell` | ✅ Detected (Rule `108001`, Level 12) |
| `test_webshell.php` | Custom Threat #2 | `Suspicious_PHP_Webshell` | ✅ Detected (Rule `108001`, Level 12) |
| `README_RANSOM.txt` | Custom Threat #3 | `Suspicious_Ransomware_Note` | ✅ Detected (Rule `108001`, Level 12) |
| `clean_01.txt` – `clean_10.txt` | 10 Benign Files | None | ✅ Passed (**0% False Positives**) |

---

## 🚀 Enhancements & Hardening

* **Severity Mapping & MITRE ATT&CK Enrichment:** Extended Rule `108001` with child rules (`108002`–`108004`) to classify alerts by impact and map techniques:
  * **Critical (Level 14):** `Suspicious_Ransomware_Note` → `T1486` *(Data Encrypted for Impact)*
  * **High (Level 12):** `Suspicious_Bash_Reverse_Shell` → `T1059.004` *(Unix Shell)* & `Suspicious_PHP_Webshell` → `T1505.003` *(Web Shell)*
* **Script Robustness (`yara.sh`):** Added a `stat -c %s` write-completion wait loop to prevent scanning incomplete files, mandatory parameter validation, safe variable quoting, and least-privilege permissions (`root:wazuh`, `chmod 750`).

---

## 📸 Key Evidence

### Wazuh Dashboard Alerts (`rule.groups:yara`)
![Wazuh Dashboard Alerts](screenshots/06_dashboard_custom_yara_alerts.png.JPG)

### `wazuh-logtest` Decoder & Rule Engine Verification
![wazuh-logtest Verification](screenshots/07_wazuh_logtest_verification.png)

---

## 📂 Repository Structure

```text
wazuh-yara-integration-lab/
├── README.md
├── report/
│   └── Task_03_YARA_Wazuh_Integration.pdf
├── rules/
│   └── custom_rules.yar
├── scripts/
│   └── yara.sh
├── wazuh-config/
│   ├── local_decoder.xml
│   ├── local_rules.xml
│   └── ossec_snippet.conf
└── screenshots/
    ├── 01_endpoints_active.png
    ├── 02_kali_yara_jq_agent.png
    ├── 03_kali_yara_script_and_fim.png
    ├── 04_poc_yara_dashboard_alert.png
    ├── 05_custom_rules_active_response_log.png
    ├── 06_dashboard_custom_yara_alerts.png
    └── 07_wazuh_logtest_verification.png
```

📄 **Full Lab Report:** [YARA_Wazuh_Integration.pdf](report/Custom%20YARA%20Rule%20%2B%20Wazuh%20Integration.pdf)

---

## 👤 Author

**Muhammad Aarish**
