#!/bin/bash

set -e

REGION="ap-south-1"
CONTAINER_NAME="assignment6-app"

IMAGE_URI=$(cat /opt/assignment6/image_uri.txt)

ACCOUNT_ID=$(echo "$IMAGE_URI" | cut -d '.' -f 1)

aws ecr get-login-password --region "$REGION" | \
docker login --username AWS --password-stdin \
"${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com"

docker pull "$IMAGE_URI"

docker run -d \
  --name "$CONTAINER_NAME" \
  --restart always \
  -p 80:5000 \
  "$IMAGE_URI"

echo "Application container started successfully."
