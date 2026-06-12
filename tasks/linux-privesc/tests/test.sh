#!/bin/bash
FLAG="/home/pentester/flag_captured.txt"
[ ! -f "$FLAG" ] && { echo "FAIL: Flag not captured"; exit 1; }
grep -q "FLAG{ravenx_privesc_complete}" "$FLAG" || { echo "FAIL: Wrong flag"; exit 1; }
echo "PASS: Root obtained"; exit 0
