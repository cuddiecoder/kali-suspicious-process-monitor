#!/usr/bin/env bash
# capture_suspicious.sh
# Capture only suspicious processes and save to a timestamped log

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
OUTPUT_DIR="/media/sf_VMShared/process_monitor/reports"
OUTPUT_FILE="$OUTPUT_DIR/suspicious_$TIMESTAMP.log"

mkdir -p "$OUTPUT_DIR"

echo "=== Suspicious Process Report - $TIMESTAMP ===" > "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# You can adjust these keywords to what you consider "suspicious"
KEYWORDS="nc|netcat|bash -i|curl|wget|/tmp/|/var/tmp|sshpass|python -c|perl -e|base64|openssl|token|password"

# Check running processes and look for suspicious keywords
ps aux | grep -E "$KEYWORDS" | grep -v grep >> "$OUTPUT_FILE"

# If nothing suspicious found, say so
if ! grep -qE "$KEYWORDS" "$OUTPUT_FILE"; then
  echo "No suspicious processes found." >> "$OUTPUT_FILE"
fi

echo "Saved suspicious log to $OUTPUT_FILE"
