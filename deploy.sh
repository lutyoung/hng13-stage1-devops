#!/bin/bash

# ============================================================================

# HNG13 Intenship DevOps Stage 1 - Automated Deployment Script

# Author: Lutful-Mannan Ghazal

# Slack Username: Lutful-MannanG

# Description: Automates setup and deployment of a Dockerized app

# ============================================================================


set -e # Exit immediately if a command exits with a non-zero status
LOG_FILE="deploy_$(date +%Y%m%d).log"



# Logging function
log() {
echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" | tee -a "$LOG_FILE"
}

# ==========================================
# 1. Collect Parameters from User Input
# ==========================================
log "Collecting user inputs..."

read -p "Enter your Git repository URL: " GIT_URL
read -p "Enter your Personal Access Token (PAT): " PAT
read -p "Enter branch name (default: main): " BRANCH
read -p "Enter remote server username: " SSH_USER
read -p "Enter remote server IP address: " SERVER_IP
read -p "Enter path to your SSH key (e.g., ~/.ssh/id_rsa): " SSH_KEY
read -p "Enter application port (container internal port): " APP_PORT

# Default branch to main if empty
BRANCH=${BRANCH:-main}

# Validate inputs
if [[ -z "$GIT_URL" || -z "$PAT" || -z "$SSH_USER" || -z "$SERVER_IP" || -z "$SSH_KEY" || -z "$APP_PORT" ]]; then
  log "Error: All fields are required."
  exit 1
fi

log "✅ User input collected successfully."

