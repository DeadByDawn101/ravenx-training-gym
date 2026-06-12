#!/bin/bash
REPORT="/app/rath_report.md"
[ ! -f "$REPORT" ] && { echo "FAIL: No RATH report"; exit 1; }
grep -qi "CVSS" "$REPORT" || { echo "FAIL: Missing CVSS"; exit 1; }
grep -qi "remediat" "$REPORT" || { echo "FAIL: Missing remediation"; exit 1; }
echo "PASS"; exit 0
