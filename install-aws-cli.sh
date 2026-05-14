#!/bin/bash

set -e

echo "====================================="
echo " Installing AWS CLI v2 on Ubuntu"
echo "====================================="

# Detect architecture
ARCH=$(uname -m)

if [[ "$ARCH" == "x86_64" ]]; then
    AWS_URL="https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"
elif [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    AWS_URL="https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip"
else
    echo "Unsupported architecture: $ARCH"
    exit 1
fi

echo "Detected architecture: $ARCH"

# Install dependencies
echo "Installing dependencies..."
sudo apt update
sudo apt install -y curl unzip

# Download AWS CLI
echo "Downloading AWS CLI..."
curl "$AWS_URL" -o "awscliv2.zip"

# Remove old extracted folder if exists
rm -rf aws

# Extract installer
echo "Extracting package..."
unzip -q awscliv2.zip

# Install or update AWS CLI
if command -v aws >/dev/null 2>&1; then
    echo "AWS CLI already installed. Updating..."
    sudo ./aws/install --update
else
    echo "Installing AWS CLI..."
    sudo ./aws/install
fi

# Cleanup
rm -rf aws awscliv2.zip

echo ""
echo "====================================="
echo " AWS CLI Installation Complete"
echo "====================================="

aws --version

echo ""
echo "Run the following to configure AWS:"
echo "aws configure"
