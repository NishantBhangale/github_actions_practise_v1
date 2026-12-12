#!/bin/bash

# Use arguments if provided (for CI), otherwise prompt interactively
ch="${1:-}"
if [ -z "$ch" ]; then
  read -p "Enter your choice (1. check cpu, 2. check memory, 3. check storage): " ch
fi

case "$ch" in
    1) echo "Top CPU consuming processes:"
       ps -aux --sort=-%cpu | head -n 10
       ;;
    2) echo "Memory utilization:"
       free -h
       ;;
    3) echo "Storage utilization:"
       df -h /
       ;;
    *) echo "Invalid selection"
       ;;
esac

MY_VAR=0

ch2="${2:-}"
if [ -z "$ch2" ]; then
  read -p "Do you want to check service status? (Yes/No): " ch2
fi

if [[ "$ch2" =~ ^[Yy]([Ee][Ss])?$ ]]; then
  systemctl status docker | grep "active"
  if [ $? -ne 0 ]; then
    MY_VAR=1
  fi
else
  echo "Skipping checkk."
fi

echo "MY_VAR is: $MY_VAR"

# Export MY_VAR to GitHub Actions if running in CI
if [ -n "$GITHUB_ENV" ]; then
  echo "MY_VAR=$MY_VAR" >> "$GITHUB_ENV"
fi
