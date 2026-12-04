#!/bin/bash
# Starter det originale PC-Plus i DOSBox-X på en Mac.
cd "$(dirname "$0")" || exit 1
D="$PWD"
mkdir -p "$D/Udskrifter"

DBX=""
for candidate in \
  "/Applications/dosbox-x.app/Contents/MacOS/dosbox-x" \
  "$HOME/Applications/dosbox-x.app/Contents/MacOS/dosbox-x" \
  "/Applications/DOSBox-X.app/Contents/MacOS/dosbox-x" \
  "$(command -v dosbox-x 2>/dev/null)"
do
  if [ -n "$candidate" ] && [ -x "$candidate" ]; then
    DBX="$candidate"
    break
  fi
done

if [ -z "$DBX" ]; then
  echo "DOSBox-X er ikke installeret. Hent det gratis fra https://dosbox-x.com"
  read -n 1 -r -p "Tryk på en tast for at lukke..."
  echo
  exit 1
fi

"$DBX" -conf "$D/dosbox-x.conf" -c "mount c \"$D/C\"" -c "mount a \"$D/DISKETTE\" -t floppy" -c "c:" -c "cd \\PCPLUS" -c "PCPLUS"
