#!/bin/bash
# Runs each onboarding step in order. Make executable first: chmod +x scripts/get_started.sh

set -e

echo "Starting Employee Onboarding Process..."

echo "Running account creation script..."
python3 scripts/account_creation.py

echo "Running software installation script..."
python3 scripts/software_install.py

echo "Running access rights assignment script..."
python3 scripts/access_rights.py

echo "Employee Onboarding Process Completed!"
