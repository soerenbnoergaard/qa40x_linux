#!/bin/bash

# Clean script for QA40x Docker setup
# Removes the Docker image and any stopped containers

IMAGE_NAME="qa40x-mono"
CONTAINER_NAME="qa40x-app"

echo "Cleaning up QA40x Docker resources"
echo "==================================="
echo ""

# Stop and remove any running/stopped containers
if [ "$(docker ps -aq -f name=$CONTAINER_NAME)" ]; then
    echo "Removing container: $CONTAINER_NAME"
    docker rm -f $CONTAINER_NAME
    if [ $? -eq 0 ]; then
        echo "✓ Container removed"
    else
        echo "✗ Failed to remove container"
    fi
else
    echo "No containers found with name: $CONTAINER_NAME"
fi

echo ""

# Remove the Docker image
if [[ "$(docker images -q $IMAGE_NAME 2> /dev/null)" != "" ]]; then
    echo "Removing Docker image: $IMAGE_NAME"
    docker rmi $IMAGE_NAME
    if [ $? -eq 0 ]; then
        echo "✓ Docker image removed"
    else
        echo "✗ Failed to remove Docker image"
        exit 1
    fi
else
    echo "No Docker image found with name: $IMAGE_NAME"
fi

echo ""
echo "Cleanup complete"
