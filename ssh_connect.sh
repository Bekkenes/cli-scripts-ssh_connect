#!/bin/bash

# Extract Host names from ssh config, excluding wildcards
hosts=$(grep -i "^Host " ~/.ssh/config | awk '{print $2}' | grep -v "\*")

# Check if any hosts exist
if [ -z "$hosts" ]; then
    echo "No hosts found in ~/.ssh/config"
    exit 1
fi

# Present selection menu
PS3="Select a server to connect: "
select host in $hosts; do
    if [ -n "$host" ]; then
        echo "Connecting to $host..."
        ssh "$host"
        break
    else
        echo "Invalid selection."
    fi
done
