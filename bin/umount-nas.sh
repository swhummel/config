#!/usr/bin/env bash
set -euo pipefail

case "${1:-umount}" in
    umount|unmount|u) exec "$HOME/bin/mount-nas.sh" umount ;;
    help|-h|--help) exec "$HOME/bin/mount-nas.sh" help ;;
    *)
        echo "Usage: $0 [umount|unmount|u|help]" >&2
        exit 2
        ;;
esac
