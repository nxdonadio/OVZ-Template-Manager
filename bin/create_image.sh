#!/bin/bash
# =============================================================
# Script: create_image.sh
# Description: Mounts a container and packages it into an OVZ template.
# Original Author: Nexar Donadio
# =============================================================

# Ensure script runs as root
if [[ $EUID -ne 0 ]]; then
   echo "Error: This script must be run as root."
   exit 1
fi

echo "--- OpenVZ Image Creator ---"

# Get Container ID
read -p "Enter Container ID (CTID) to clone: " CTID

# Check if Container is running
STATUS=$(vzctl status $CTID | awk '{print $3}')
if [ "$STATUS" == "running" ]; then
    echo "Error: Container $CTID is running. Please stop it before creating a template."
    exit 1
fi

echo "Mounting Container $CTID..."
vzctl mount $CTID || { echo "Failed to mount CTID $CTID"; exit 1; }

# Define Paths
SOURCE_DIR="/vz/root/$CTID"
TARGET_DIR="/vz/template/cache"

# Get Template Name
echo "Enter Template Name (Format: OS-version-arch-name.tar.gz)"
echo "Example: almalinux-8-x86_64-cpanel-v110.tar.gz"
read -p "Template Name: " TEMPLATE_NAME

echo "Packing filesystem... This may take a few minutes."
cd "$SOURCE_DIR"
tar -cvzpf "$TARGET_DIR/$TEMPLATE_NAME" . --numeric-owner || exit 1

echo "Converting to OpenVZ Cache..."
/usr/libexec/ovz-template-converter --verbose "$TARGET_DIR/$TEMPLATE_NAME"

# Cleanup
cd - > /dev/null
vzctl umount $CTID

echo "Success! Template and Cache created at $TARGET_DIR/$TEMPLATE_NAME"
