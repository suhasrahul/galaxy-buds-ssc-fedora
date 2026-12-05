#!/usr/bin/env bash
# Samsung Seamless Codec (SSC) for Galaxy Buds over PipeWire, using the reverse-engineered plugin
# from https://github.com/lori28167/SamsungScalableCodec-linux (experimental; tested on Buds3 Pro).
#
#   bash install.sh              install build tools, build, test, install, restart audio
#   bash install.sh --status     show the codec your Buds are using
#   bash install.sh --uninstall  remove the plugin (back to AAC)
#
# Run it again after every PipeWire update: the plugin must match the installed PipeWire version.
set -euo pipefail

SRC="${SSC_SRC:-$HOME/.local/src/SamsungScalableCodec-linux}"   # where the plugin source is downloaded
REPO=https://github.com/lori28167/SamsungScalableCodec-linux.git

if [ ! -d "$SRC/.git" ]; then
  echo "==> Downloading the plugin source"
  mkdir -p "$(dirname "$SRC")"
  git clone -q "$REPO" "$SRC"
fi

case "${1:-}" in
  --status|--uninstall) exec "$SRC/install.sh" "$1" ;;
  "") ;;
  *) echo "unknown option $1"; exit 1 ;;
esac

echo "==> Installing build tools (asks for your password)"
sudo dnf install -y meson gcc pipewire-devel bluez-libs-devel

echo "==> Building, testing and installing the plugin"
# A build from an older PipeWire version must not be reused
rm -rf "$SRC/build"
"$SRC/install.sh"

echo
echo "==> Reconnecting your Buds"
mac=$(bluetoothctl devices Connected | awk '/Buds/ {print $2; exit}')
if [ -n "$mac" ]; then
  bluetoothctl disconnect "$mac" >/dev/null; sleep 3
  bluetoothctl connect "$mac" >/dev/null || true; sleep 5
else
  echo "Buds not connected: connect them now, then run: bash $0 --status"
fi

"$SRC/install.sh" --status
echo
echo "Codec 'ssc' = working. 'aac' or 'sbc' = the Buds refused it and audio fell back safely."
echo "For 96 kHz UHQ: Settings > Sound > Output, choose the 'SSC UHQ' profile (start at low volume)."
