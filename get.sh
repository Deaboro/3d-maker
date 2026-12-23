#!/usr/bin/env bash
# 3D Maker: downloads the installer, checks it and starts it. Run it again any time to update.
#   curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash                    install or update
#   curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash -s -- --check      only look if this PC is good enough
#   curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash -s -- --no-ai      without the 3D AI, for a PC with no suitable graphics card
#   curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash -s -- --uninstall  take it off again; what you made stays
set -euo pipefail
main() {
    local url="https://raw.githubusercontent.com/Deaboro/3d-maker/main/3d-maker.tar.gz" sum="66094754a20ff718ac18e485d4088e9f2420798b0294d25fb1f2cb133535612d" to="$HOME/.local/share/3d-maker-setup" do=install
    [ "$(uname -s)" = Linux ] || { echo "3D Maker only works on Linux."; exit 2; }
    [ "$(id -u)" != 0 ] || { echo "Please run this as yourself, without sudo."; exit 2; }
    if [ "${1:-}" = --uninstall ]; then do=uninstall; shift; fi
    if [ "$do" = install ] || [ ! -x "$to/uninstall.sh" ]; then
        tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
        echo "Downloading 3D Maker..."
        if command -v curl >/dev/null; then curl -fsSL "$url" -o "$tmp/p.tar.gz"; elif command -v wget >/dev/null; then wget -qO "$tmp/p.tar.gz" "$url"; else echo "This needs curl or wget."; exit 2; fi
        echo "$sum  $tmp/p.tar.gz" | sha256sum -c --quiet - >/dev/null 2>&1 || { echo "The download is damaged or was changed. Nothing was installed."; exit 1; }
        mkdir "$tmp/x"; tar -xzf "$tmp/p.tar.gz" -C "$tmp/x" --strip-components=1 --no-same-owner
        mkdir -p "$(dirname "$to")"; rm -rf "$to.new"; mv "$tmp/x" "$to.new"; chmod 755 "$to.new"; rm -rf "$to"; mv "$to.new" "$to"
    fi
    export MAKER3D_LINE="curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash"
    # the questions need the keyboard, because this script itself comes in through the pipe
    if { : < /dev/tty; } 2>/dev/null; then "$to/$do.sh" "$@" < /dev/tty; else "$to/$do.sh" "$@" < /dev/null; fi
}
main "$@"
