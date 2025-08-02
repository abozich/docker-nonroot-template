#!/bin/bash

# Detect UID and GID of the user running the script
LOCAL_UID=$(id -u)
LOCAL_GID=$(id -g)

# Create or overwrite .env file
cat <<EOF > .env
LOCAL_UID=${LOCAL_UID}
LOCAL_GID=${LOCAL_GID}
EOF

echo ".env file created with UID=${LOCAL_UID} and GID=${LOCAL_GID}"
