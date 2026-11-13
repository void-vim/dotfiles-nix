# Quarantine-based recursive deletion script
# Moves targeted files/directories to a local trash staging area instead of unlinking them immediately.

TRASH_DIR="${HOME}/.local/share/safe_trash"
mkdir -p "$TRASH_DIR"

for arg in "$@"; do
    if [[ "$arg" =~ ^- ]]; then
        continue
    fi

    if [[ ! -e "$arg" ]]; then
        echo "[ERROR] Path does not exist: $arg" >&2
        continue
    fi

    target_name="$(basename "$arg")"
    timestamp="$(date +%s)"
    destination="${TRASH_DIR}/${target_name}_${timestamp}"

    mv "$arg" "$destination"
    echo "[INFO] Moved $arg to quarantine at $destination"
done
