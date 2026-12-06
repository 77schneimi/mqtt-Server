#!/bin/bash
#
# Grant proper permissions to MQTT Server files
# This script fixes permission issues for the mosquitto config and password files
#

MQTT_DIR="/home/piUser/develop/Blessed-Repository/projects/mqtt-Server"

echo "Setting permissions for MQTT Server files..."

# Config file: readable, not executable
echo "- Updating mosquitto.conf permissions..."
sudo chmod 644 "$MQTT_DIR/config/mosquitto.conf"

# Set restrictive permissions on password file (owner read/write only)
echo "- Updating mosquitto.passwd permissions..."
sudo chmod 0600 "$MQTT_DIR/config/mosquitto.passwd"

# Credentials for clients: only readable by the current user
echo "- Updating mqtt_credentials.yaml permissions..."
chmod 600 "$MQTT_DIR/secrets/mqtt_credentials.yaml"

echo "✓ Permissions updated successfully"
