#!/bin/bash

# Build script for QA40x Docker image
# This builds the Docker image with the v1.201 X11 patch applied

IMAGE_NAME="qa40x-mono"

echo "Building QA40x Docker image: $IMAGE_NAME"
echo "========================================"
echo ""

# Check if QA40x directory exists
if [ ! -d "QA40x" ]; then
    echo "ERROR: QA40x directory not found!"
    echo "Please ensure the QA40x application files are in ./QA40x/"
    echo "Obtain this by downloading an installer from https://github.com/QuantAsylum/QA40x/releases"
    echo "Then use Wine to install it and copy QA40x folder from the ~/.wine/drive_c/Program Files (x86)/ to here."
    exit 1
fi

# Build the image
echo "Building Docker image..."
docker build -t $IMAGE_NAME .

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Docker image built successfully: $IMAGE_NAME"
    echo ""
    echo "=========================================="
    echo "IMPORTANT: USB DEVICE ACCESS REQUIRED"
    echo "=========================================="
    echo ""
    echo "To use QA40x hardware, add these udev rules on your HOST system:"
    echo "Add a file with fhe following contents at /etc/udev/rules.d/70-qa40x.rules:"
    echo ""
    echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="4e37", MODE="0666"'
    echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="4e39", MODE="0666"'
    echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="1fc9", ATTRS{idProduct}=="0022", MODE="0666"'
    echo ""
    echo "Then reload udev rules:"
    echo ""
    echo "sudo udevadm control --reload-rules && sudo udevadm trigger"
    echo ""
else
    echo ""
    echo "✗ Failed to build Docker image"
    exit 1
fi
