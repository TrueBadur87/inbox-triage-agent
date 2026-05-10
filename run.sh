#!/bin/bash
# Inbox Triage Agent runner
# Usage: ./run.sh

cd "$(dirname "$0")"

claude --print "Run the inbox triage process as defined in CLAUDE.md. \
Process all unread emails from the last 24 hours. \
Output the summary table when done." \
  --output-format text \
  --permission-mode acceptEdits
