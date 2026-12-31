#!/bin/bash
# Installe la synchro automatique toutes les 10 minutes sur Mac (launchd).
set -eu

REPO="${SECOND_BRAIN_DIR:-$HOME/second-brain-agentique}"
LABEL="com.second-brain-agentique.sync"
DEST="$HOME/Library/LaunchAgents/$LABEL.plist"

if [ ! -d "$REPO/.git" ]; then
  echo "Vault introuvable : $REPO (clone d'abord le dépôt)"; exit 1
fi

mkdir -p "$HOME/Library/LaunchAgents"
sed "s|__REPO__|$REPO|g" "$REPO/automatisations/$LABEL.plist" > "$DEST"

launchctl bootout "gui/$(id -u)/$LABEL" >/dev/null 2>&1 || true
launchctl bootstrap "gui/$(id -u)" "$DEST"

echo "Synchro installée : toutes les 10 minutes."
echo "Journal : tail -n 20 /tmp/second-brain-agentique-sync.log"
