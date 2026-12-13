#!/bin/sh
# SquelchBox Pi: one-line install or update on a Raspberry Pi (Raspberry Pi OS, Pi 2 v1.2 / 3 / 4 / 5 / Zero 2):
#   curl -fsSL https://raw.githubusercontent.com/RedTech443/squelchbox-releases/main/install-pi.sh | sudo sh
# The app's Update Pi button runs this same script (as /usr/local/sbin/squelchbox-pi-update <user>).
# Downloads the latest SquelchBox Pi from the Releases page, checks its checksum, installs the
# service and prints the pairing code. Running it again updates it (settings and code are kept).
set -e
REPO="RedTech443/squelchbox-releases"
BASE="https://github.com/$REPO/releases/latest/download"

if [ "$(id -u)" != 0 ]; then echo "Run it with sudo:  curl -fsSL https://raw.githubusercontent.com/$REPO/main/install-pi.sh | sudo sh"; exit 1; fi
case "$(uname -m)" in
  aarch64|arm64) ARCH=arm64 ;;
  armv7l|armv8l) ARCH=armv7 ;;
  *) echo "This Pi ($(uname -m)) isn't supported: SquelchBox Pi needs a Raspberry Pi 2 v1.2, 3, 4, 5 or Zero 2."; exit 1 ;;
esac
command -v curl >/dev/null || { echo "curl is needed: sudo apt install curl"; exit 1; }
command -v arecord >/dev/null || { echo "Installing alsa-utils (arecord/aplay)…"; apt-get install -y alsa-utils >/dev/null; }

T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
F="squelchbox-pi-$ARCH.tar.gz"
echo "Downloading $F…"
curl -fsSL -o "$T/$F" "$BASE/$F"
curl -fsSL -o "$T/SHA256SUMS.txt" "$BASE/SHA256SUMS.txt"
(cd "$T" && grep " $F\$" SHA256SUMS.txt | sha256sum -c --quiet -) || { echo "Checksum check failed: not installing."; exit 1; }
tar xzf "$T/$F" -C "$T"
cd "$T/squelchbox-pi-$ARCH"
sh install.sh "${1:-${SUDO_USER:-root}}"
IP=$(hostname -I 2>/dev/null | awk '{print $1}')
echo
echo "Done. In SquelchBox: Settings -> Radio -> Connection: Network, address ${IP:-<the address of this Pi>}, port 7355, and the pairing code above."
