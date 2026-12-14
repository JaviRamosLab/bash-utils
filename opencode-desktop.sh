#!/usr/bin/env bash
# opencode-desktop: Launch OpenCode Desktop for a given project directory.

set -euo pipefail

# Use the first argument as the target directory, default to current directory.
TARGET_DIR="${1:-.}"

# Resolve to an absolute path for reliability.
ABS_DIR="$(cd "$TARGET_DIR" && pwd)"

# Build the custom URL that OpenCode Desktop understands.
# Source: opencode-open-in-desktop (npm) uses this exact URL format.
URL="opencode://open-project?directory=${ABS_DIR}"

# Launch using the system's default URL handler.
# On Linux, xdg-open is the standard; macOS uses 'open', Windows uses 'start'.
case "$(uname -s)" in
    Linux*)   xdg-open "$URL" ;;
    Darwin*)  open "$URL" ;;
    MINGW*|MSYS*|CYGWIN*) start "$URL" ;;
    *)
        echo "Unsupported OS: $(uname -s)" >&2
        exit 1
        ;;
esac