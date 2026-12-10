#!/usr/bin/env bash
set -euo pipefail

SERVER="192.168.25.121"
SHARE="Multimedia"
SMB_USER="swen"
MOUNT_POINT="/mnt/faxe/$SHARE"

usage() {
    cat <<USAGE
Usage: $0 [mount|m|unmount|umount|u|help|-h|--help]

Mount or unmount the NAS SMB share.
Mount point: $MOUNT_POINT
The SMB password is requested interactively and is not stored in this script.

Commands:
  mount, m             Mount the NAS share (default)
  unmount, umount, u   Unmount the NAS share
  help, -h, --help     Show this help
USAGE
}

mount_share() {
    if mountpoint -q "$MOUNT_POINT"; then
        echo "Already mounted: $MOUNT_POINT"
        return 0
    fi

    sudo mkdir -p "$MOUNT_POINT"
    echo "Mounting //$SERVER/$SHARE at $MOUNT_POINT as SMB user $SMB_USER..."
    if ! sudo mount -t cifs "//$SERVER/$SHARE" "$MOUNT_POINT" \
        -o "username=$SMB_USER,uid=$(id -u),gid=$(id -g),iocharset=utf8"; then
        echo "Mount failed: //$SERVER/$SHARE -> $MOUNT_POINT" >&2
        return 1
    fi

    if mountpoint -q "$MOUNT_POINT"; then
        echo "Mount successful: $MOUNT_POINT"
    else
        echo "Mount command returned, but mount point is not mounted: $MOUNT_POINT" >&2
        return 1
    fi
}

unmount_share() {
    if ! mountpoint -q "$MOUNT_POINT"; then
        echo "Not mounted: $MOUNT_POINT"
        return 0
    fi

    if sudo umount "$MOUNT_POINT"; then
        echo "Unmount successful: $MOUNT_POINT"
    else
        echo "Unmount failed: $MOUNT_POINT" >&2
        return 1
    fi
}

case "${1:-mount}" in
    mount|m) mount_share ;;
    unmount|umount|u) unmount_share ;;
    help|-h|--help) usage ;;
    *)
        echo "Unknown command: $1" >&2
        usage >&2
        exit 2
        ;;
esac
