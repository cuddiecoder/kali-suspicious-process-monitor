# Suspicious Process Monitor for Kali Linux

This project is a simple Bash script that monitors running processes on a Kali Linux system and records suspicious activity. It helps identify potentially malicious processes such as reverse shells, unauthorized network listeners, or scripts running from unusual locations.

## How It Works

The script checks all currently running processes and searches for specific keywords that may indicate suspicious activity. If any matching processes are found, they are saved to a timestamped log file in the `reports/` directory.

Each log file contains:
- The date and time of the scan
- The matching suspicious process entries
- A message indicating whether anything suspicious was found

## Usage

1. Clone this repository:
   ```bash
   git clone https://github.com/cuddiecoder/process_monitor.git
   cd process_monitor

