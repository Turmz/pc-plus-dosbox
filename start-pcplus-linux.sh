#!/bin/bash
# Starter det originale PC-Plus i DOSBox-X på Linux (installer fx via flatpak eller apt).
cd "$(dirname "$0")" || exit 1
D="$PWD"
mkdir -p "$D/Udskrifter"

if command -v dosbox-x >/dev/null 2>&1; then
  DBX=("$(command -v dosbox-x)")
elif command -v flatpak >/dev/null 2>&1 && flatpak info com.dosbox_x.DOSBox-X >/dev/null 2>&1; then
  DBX=(flatpak run com.dosbox_x.DOSBox-X)
else
  echo "DOSBox-X er ikke installeret. Hent det gratis fra https://dosbox-x.com (eller via flatpak: flatpak install flathub com.dosbox_x.DOSBox-X)"
  exit 1
fi

"${DBX[@]}" -conf "$D/dosbox-x.conf" -c "mount c \"$D/C\"" -c "mount a \"$D/DISKETTE\" -t floppy" -c "c:" -c "cd \\PCPLUS" -c "PCPLUS"
