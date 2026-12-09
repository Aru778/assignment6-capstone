#!/bin/bash

set -e

for attempt in {1..12}; do
    if curl --fail --silent http://localhost/health >/dev/null; then
        echo "Application health check succeeded."
        exit 0
    fi

    echo "Waiting for application to become healthy... ($attempt/12)"
    sleep 5
done

echo "Application health check failed."
exit 1