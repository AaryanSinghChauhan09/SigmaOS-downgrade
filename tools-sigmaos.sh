#!/bin/bash
# tools-sigmaos.sh - Interconnect tool for SigmaOS-downgrade
# Provides integration with other SigmaOS components.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
    cat <<EOF
Usage: tools-sigmaos.sh <command> [args]

Commands:
  info        Show component information
  list        List available versions
  downgrade   Downgrade a package
  snapshot    List available snapshots
  peers       List peer components
  link        Link with peer components
  status      Show component status
  sync        Sync with peer components

Examples:
  tools-sigmaos.sh info
  tools-sigmaos.sh list firefox
  tools-sigmaos.sh downgrade firefox
  tools-sigmaos.sh snapshot
EOF
}

case "${1:-}" in
    info)
        echo "Component: SigmaOS-downgrade"
        echo "Kind: tool"
        echo "Version: 0.1.0"
        echo "Provides: package-downgrade, downgrade, version-rollback"
        echo "Depends: sigmaos-pacman, sigmaos-update-system, sigmaos-generations"
        ;;
    list)
        shift
        "$SCRIPT_DIR/sigmaos-downgrade" --list "$@"
        ;;
    downgrade)
        shift
        "$SCRIPT_DIR/sigmaos-downgrade" "$@"
        ;;
    snapshot)
        echo "Available snapshots:"
        if [[ -d "${SNAPSHOT_DIR:-/var/lib/sigmaos/snapshots}" ]]; then
            ls -1 "${SNAPSHOT_DIR:-/var/lib/sigmaos/snapshots}" | head -20
        else
            echo "No snapshots found"
        fi
        ;;
    peers)
        echo "Peer components:"
        echo "  - SigmaOS-update-system (system updates)"
        echo "  - SigmaOS-generations (system generations)"
        echo "  - SigmaOS-pacman (Arch PM wrapper)"
        echo "  - SigmaOS-btrfs-subvols (Btrfs snapshots)"
        echo "  - SigmaOS-zfs-snapshots (ZFS snapshots)"
        ;;
    link)
        echo "Linking with peers..."
        for peer in sigmaos-update-system sigmaos-generations sigmaos-pacman; do
            if command -v "$peer" &>/dev/null || [[ -f "/usr/local/bin/$peer" ]]; then
                echo "  ✓ $peer found"
            else
                echo "  ✗ $peer not found"
            fi
        done
        ;;
    status)
        echo "SigmaOS-downgrade status:"
        echo "  Script: $SCRIPT_DIR/sigmaos-downgrade"
        echo "  Executable: $(test -x "$SCRIPT_DIR/sigmaos-downgrade" && echo yes || echo no)"
        echo "  Package cache: ${PKG_CACHE:-/var/cache/pacman/pkg}"
        echo "  Snapshot dir: ${SNAPSHOT_DIR:-/var/lib/sigmaos/snapshots}"
        ;;
    sync)
        echo "Syncing downgrade data..."
        # Check package cache
        if [[ -d "${PKG_CACHE:-/var/cache/pacman/pkg}" ]]; then
            echo "  Package cache: $(ls "${PKG_CACHE:-/var/cache/pacman/pkg}" | wc -l) packages"
        fi
        ;;
    *)
        usage
        exit 1
        ;;
esac
