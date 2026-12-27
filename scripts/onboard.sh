#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: $0 <username> [temp_password] [--local-only]"
    exit 1
fi

USERNAME="$1"
PASSWORD="${2:-TengeFlow2026!}"
LOCAL_ONLY="${3:-}"
GROUP_NAME="tengeflow"
WIN_HOST="Team18@192.168.56.10"

if getent group "$GROUP_NAME" >/dev/null; then
    echo "[Linux] Group '$GROUP_NAME' already exists - skipping."
else
    sudo groupadd "$GROUP_NAME"
    echo "[Linux] Created group '$GROUP_NAME'."
fi

if id "$USERNAME" &>/dev/null; then
    echo "[Linux] User '$USERNAME' already exists - skipping creation."
else
    sudo useradd -m -s /bin/bash "$USERNAME"
    echo "${USERNAME}:${PASSWORD}" | sudo chpasswd
    echo "[Linux] Created user '$USERNAME'."
fi

if id -nG "$USERNAME" | grep -qw "$GROUP_NAME"; then
    echo "[Linux] '$USERNAME' is already in '$GROUP_NAME'."
else
    sudo usermod -aG "$GROUP_NAME" "$USERNAME"
    echo "[Linux] Added '$USERNAME' to '$GROUP_NAME'."
fi

if [ "$LOCAL_ONLY" != "--local-only" ]; then
    echo "[Linux -> Windows] Triggering onboarding on $WIN_HOST..."
    ssh -o StrictHostKeyChecking=accept-new "$WIN_HOST" "powershell -NoProfile -ExecutionPolicy Bypass -File C:\\tengeflow\\onboard.ps1 -Username $USERNAME -Password $PASSWORD -LocalOnly"
    echo "[Done] Employee '$USERNAME' is onboarded on both Linux and Windows."
fi
