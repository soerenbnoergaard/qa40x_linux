#!/bin/bash

# Run script for QA40x Docker container
# Starts the QA40x application with X11 and USB access

IMAGE_NAME="qa40x-mono"
CONTAINER_NAME="qa40x-app"

# Check if image exists
if [[ "$(docker images -q $IMAGE_NAME 2> /dev/null)" == "" ]]; then
    echo "ERROR: Docker image '$IMAGE_NAME' not found!"
    echo "Please build it first: ./docker_build.sh"
    exit 1
fi

# Remove existing container if it exists
if [ "$(docker ps -aq -f name=$CONTAINER_NAME)" ]; then
    echo "Removing existing container $CONTAINER_NAME..."
    docker rm -f $CONTAINER_NAME
fi

# Allow X server access for Docker
xhost +local:docker 2>/dev/null

echo "Starting QA40x application in Docker..."
echo ""

# Run the container with:
# - X11 forwarding for GUI
# - USB device passthrough (privileged mode for full USB access)
# - Host network mode for better USB communication
# - Volume mount for X11 socket
docker run -it --rm \
    --name $CONTAINER_NAME \
    --privileged \
    -v /dev/bus/usb:/dev/bus/usb \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -e DISPLAY=$DISPLAY \
    --network host \
    $IMAGE_NAME

EXIT_CODE=$?

# Cleanup: Revoke X server access
xhost -local:docker 2>/dev/null

echo ""
echo "Container stopped"

exit $EXIT_CODE
