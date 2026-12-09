#!/bin/bash

set -e

if ! command -v docker >/dev/null 2>&1; then
    dnf install -y docker
fi

systemctl enable docker
systemctl start docker

echo "Docker installation and service verification completed."
