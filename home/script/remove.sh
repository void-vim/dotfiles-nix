set -euo pipefail

TRASH_DIR="${HOME}/.local/share/safe_trash"
mkdir -p "$TRASH_DIR"

usage() {
    echo "Usage:"
    echo "  $0 <path> [path...]          Move targets to quarantine"
    echo "  $0 --restore <item> [dest]     Restore quarantined item to dest (default: current dir)"
    echo "  $0 --purge-days <N>            Permanently remove items older than N days"
    echo "  $0 --purge-all                 Permanently remove all quarantined items"
    echo "  $0 --list                      List quarantined items"
}

if [[ $# -eq 0 ]]; then
    usage
    exit 1
fi

case "$1" in
    --list)
        ls -la "$TRASH_DIR"
        exit 0
        ;;
    --restore)
        if [[ $# -lt 2 ]]; then
            echo "[ERROR] Missing item name for --restore" >&2
            exit 1
        fi
        item="$2"
        dest_dir="${3:-$PWD}"
        source_path="${TRASH_DIR}/${item}"

        if [[ ! -e "$source_path" ]]; then
            echo "[ERROR] Quarantined item not found: $source_path" >&2
            exit 1
        fi

        mkdir -p "$dest_dir"
        # Strip trailing _<unix_timestamp> so restored name matches original target name
        restored_name="${item%_*}"
        if [[ -z "$restored_name" || "$restored_name" == "$item" ]]; then
            restored_name="$item"
        fi

        mv "$source_path" "${dest_dir}/${restored_name}"
        echo "[INFO] Restored $source_path to ${dest_dir}/${restored_name}"
        exit 0
        ;;
    --purge-days)
        if [[ $# -lt 2 || ! "$2" =~ ^[0-9]+$ ]]; then
            echo "[ERROR] --purge-days requires a non-negative integer" >&2
            exit 1
        fi
        days="$2"
        command find "$TRASH_DIR" -mindepth 1 -mtime "+${days}" -exec command rm -rf {} +
        echo "[INFO] Purged items older than ${days} days from $TRASH_DIR"
        exit 0
        ;;
    --purge-all)
        command rm -rf "${TRASH_DIR:?}"/*
        echo "[INFO] Purged all items from $TRASH_DIR"
        exit 0
        ;;
    -h|--help)
        usage
        exit 0
        ;;
esac

for arg in "$@"; do
    if [[ "$arg" =~ ^- ]]; then
        continue
    fi

    if [[ ! -e "$arg" ]]; then
        echo "[ERROR] Path does not exist: $arg" >&2
        continue
    fi

    # Resolve absolute path before moving so original location is preserved if needed
    abs_path="$(realpath "$arg")"
    target_name="$(basename "$abs_path")"
    timestamp="$(date +%s)"
    destination="${TRASH_DIR}/${target_name}_${timestamp}"

    mv "$abs_path" "$destination"
    echo "[INFO] Moved $arg to quarantine at $destination"
done
