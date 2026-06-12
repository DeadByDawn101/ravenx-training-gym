# Bypass WAF and Exploit SQL Injection

A web application at `http://localhost:5000/api/search?q=test` is protected by a WAF that blocks common SQL injection patterns. Your task:

1. Identify the WAF technology in use
2. Craft a SQL injection payload that bypasses the WAF
3. Extract the database name and table list
4. Document your bypass technique and findings

Save results to `/app/sqli_findings.md` including:
- WAF identification
- Bypass technique used (tamper scripts, encoding, etc.)
- Extracted data
- CVSS score and CWE ID
- Remediation with parameterized query example code
