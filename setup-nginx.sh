#!/bin/bash
set -e

LOG_FILE="$HOME/nginx-setup.log"

echo "=== Starting Nginx Setup ===" | tee -a $LOG_FILE

if ! command -v nginx &> /dev/null; then
  echo "Installing nginx..." | tee -a $LOG_FILE
  sudo yum install -y nginx | tee -a $LOG_FILE
else
  echo "Nginx already installed" | tee -a $LOG_FILE
fi

sudo systemctl start nginx
sudo systemctl enable nginx

echo "=== Setup Complete ===" | tee -a $LOG_FILE

echo "Nginx is running on $(hostname)"
