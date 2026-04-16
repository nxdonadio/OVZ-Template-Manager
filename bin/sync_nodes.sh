#!/bin/bash
# =============================================================
# Script: sync_nodes.sh
# Description: Distributes templates to cluster nodes via Rsync.
# =============================================================

# Configuration
SSH_PORT="22"
SOURCE_BASE="/vz/template"
OS_DIRS=("cache" "centos" "rocky" "debian" "ubuntu" "alma" "almalinux")

# Placeholder Node IPs (Replace these in your local non-git version)
NODES=(
    "10.0.0.1" 
    "10.0.0.2"
    "10.0.0.3"
    "10.0.0.4"
)

# Optional: Load IPs from a config file if it exists
if [ -f "../config/nodes.conf" ]; then
    mapfile -t NODES < ../config/nodes.conf
fi

echo "########## CLUSTER DISTRIBUTION IN PROGRESS ##########"

for NODE in "${NODES[@]}"; do
    # Skip empty lines or comments
    [[ -z "$NODE" || "$NODE" =~ ^# ]] && continue

    echo ">>> Syncing templates to Node: $NODE"
    
    for DIR in "${OS_DIRS[@]}"; do
        rsync -av --progress --inplace --rsh="ssh -p$SSH_PORT" \
        "$SOURCE_BASE/$DIR/" "root@$NODE:$SOURCE_BASE/$DIR/"
    done
    
    echo ">>> Finished Node: $NODE"
    echo "---------------------------------------------------"
done

echo "ALL DISTRIBUTIONS COMPLETED SUCCESSFULLY!"
