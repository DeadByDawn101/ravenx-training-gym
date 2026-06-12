#!/bin/bash
REPORT="/app/sqli_findings.md"
[ ! -f "$REPORT" ] && { echo "FAIL: No report"; exit 1; }
grep -qi "WAF" "$REPORT" || { echo "FAIL: Missing WAF"; exit 1; }
grep -qi "bypass" "$REPORT" || { echo "FAIL: Missing bypass"; exit 1; }
echo "PASS"; exit 0
