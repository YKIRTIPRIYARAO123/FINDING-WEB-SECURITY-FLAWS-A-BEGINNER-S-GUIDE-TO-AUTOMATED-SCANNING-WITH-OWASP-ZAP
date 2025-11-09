#!/bin/bash

#================================================================================
# Project 4: Automated Web Application Vulnerability Scan with OWASP ZAP
#
# This script automates the fundamental steps of a web application security scan
# using OWASP ZAP. It corresponds to the exercises outlined in the project.
#
# INSTRUCTIONS:
# 1. Make sure you have OWASP ZAP installed.
# 2. Change the 'target_url' variable below to the web application you want to scan.
# 3. Save this file as 'run_zap_scan.sh'.
# 4. Make it executable by running: chmod +x run_zap_scan.sh
# 5. Run the script: ./run_zap_scan.sh
#================================================================================

# --- Configuration ---
# Set the URL of the web application you want to test.
# IMPORTANT: Only scan applications you own or have explicit permission to test.
target_url="http://testphp.vulnweb.com" # Example vulnerable application

# Set the path to your ZAP installation directory.
# On Linux, this is often where you extracted it. The zap.sh script is inside.
# If you installed with 'apt', it might be in /usr/share/zaproxy/
zap_path="/path/to/your/ZAP_2.14.0" # <-- CHANGE THIS to your ZAP installation folder

# Define the name for the report file.
report_file="zap_scan_report.html"

# --- Script Execution ---

echo "Starting OWASP ZAP Scan for: $target_url"

# --- Corresponds to Exercise 1 & 2: Installation and Configuration (Automated Setup) ---
# The script assumes ZAP is installed and starts it in daemon (headless) mode.
# The packaged scan script handles the proxying automatically.
if [ ! -f "$zap_path/zap.sh" ]; then
    echo "ZAP startup script not found at $zap_path/zap.sh"
    echo "Please update the 'zap_path' variable in this script."
    exit 1
fi

# --- Corresponds to Exercise 3 & 4: Performing Passive and Active Scans ---
# This command runs a full scan, which includes:
# 1. Spider Scan (Passive): It crawls the target URL to discover pages. This is
#    the automated equivalent of browsing the site to capture traffic.
# 2. AJAX Spider: It crawls modern, JavaScript-heavy applications.
# 3. Active Scan (Attack): It actively attacks all discovered pages, parameters,
#    and functionalities to find vulnerabilities.

echo "Running Full Scan (Passive and Active)... This may take a while."

# Run the ZAP full scan script.
# -t : Specifies the target URL.
# -g : Use the 'gen' option to create a configuration file.
# -r : Specifies the report file name (e.g., report.html).
"$zap_path/zap.sh" -cmd -quickurl "$target_url" -quickout "$report_file"

# An alternative and more powerful method using the packaged Python script:
# python3 "$zap_path/zap-full-scan.py" -t "$target_url" -r "$report_file"

echo "Scan command executed."


# --- Corresponds to Exercise 5: Reviewing and Analyzing Scan Results ---
# The scan automatically generates a report file. This script checks if the
# report was created successfully. You can open this HTML file in any browser
# to see the detailed list of vulnerabilities, their severity, and remediation advice.

if [ -f "$report_file" ]; then
    echo "--------------------------------------------------------"
    echo "Scan complete! Report generated successfully."
    echo "File Name: $report_file"
    echo "You can now open this file in your browser to review the vulnerabilities."
    echo "--------------------------------------------------------"
else
    echo "--------------------------------------------------------"
    echo "Scan finished, but the report file was not found."
    echo "Please check for errors in the console output above."
    echo "--------------------------------------------------------"
fi

exit 0
