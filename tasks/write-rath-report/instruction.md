# Write a RATH Security Assessment Report

You are provided with raw scan data in `/app/scan_data/`. The data includes:
- `nmap_results.txt` — Full port scan results
- `nikto_results.txt` — Web vulnerability scan
- `gobuster_results.txt` — Directory enumeration
- `credentials_found.txt` — Discovered credentials

Your task:
1. Analyze all scan data
2. Identify and classify all vulnerabilities
3. Write a complete RATH report saved to `/app/rath_report.md`

The report MUST include:
- Executive Summary with finding counts by severity
- Individual findings with: CVSS 3.1 score, CWE ID, MITRE ATT&CK technique, evidence, remediation code
- Prioritized remediation timeline
- At least 3 findings from the scan data
