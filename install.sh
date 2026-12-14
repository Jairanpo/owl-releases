#!/usr/bin/env bash
# Installs Owl on this Linux computer, from https://jairanpo.github.io/owl-releases.
# Chrome on Linux takes an extension from outside its store only through a
# policy: this writes one (needs sudo) that installs Owl and keeps it
# updated. Firefox installs the signed file from a click, and updates
# itself from then on.
#
#   bash install.sh
set -euo pipefail

policy='{
  "ExtensionSettings": {
    "mobihlbhaggecemmbiceogodiblcodkh": {
      "installation_mode": "normal_installed",
      "update_url": "https://jairanpo.github.io/owl-releases/chrome/updates.xml"
    }
  }
}'

if command -v google-chrome >/dev/null; then
  sudo mkdir -p /etc/opt/chrome/policies/managed
  echo "$policy" | sudo tee /etc/opt/chrome/policies/managed/owl.json >/dev/null
  echo "Chrome: restart it (or chrome://policy → Reload policies); Owl installs within a minute."
fi

# Firefox's copy comes once Mozilla has signed it; until then, none here.
if command -v firefox >/dev/null; then
  if curl -fsIo /dev/null "https://jairanpo.github.io/owl-releases/firefox/owl.xpi"; then
    echo "Firefox: press Add in the tab that opens."
    firefox "https://jairanpo.github.io/owl-releases/firefox/owl.xpi" >/dev/null 2>&1 &
  else
    echo "Firefox: no signed copy released yet; run this again later."
  fi
fi
