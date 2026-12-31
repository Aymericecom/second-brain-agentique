#!/bin/bash
# Synchro du second brain agentique avec GitHub.
# Lancé toutes les 10 minutes par launchd, ou à la main : bash automatisations/sync.sh
set -u
export PATH=/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin

REPO="${SECOND_BRAIN_DIR:-$HOME/second-brain-agentique}"
BRANCHE="main"
LOG=/tmp/second-brain-agentique-sync.log
LOCK=/tmp/second-brain-agentique-sync.lock
MSG="auto-sync $(date '+%Y-%m-%d %H:%M')"

log(){ echo "$(date '+%F %T') $*" >> "$LOG"; }

# Garde le journal court
if [ -f "$LOG" ] && [ "$(wc -l < "$LOG")" -gt 2000 ]; then
  tail -n 1000 "$LOG" > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"
fi

# Un seul passage à la fois (verrou abandonné après 30 min)
if ! mkdir "$LOCK" 2>/dev/null; then
  if [ -n "$(find "$LOCK" -maxdepth 0 -mmin +30 2>/dev/null)" ]; then
    rm -rf "$LOCK"; mkdir "$LOCK" || exit 0
  else
    log "verrou pris, saut"; exit 0
  fi
fi
trap 'rm -rf "$LOCK"' EXIT

cd "$REPO" || { log "ERREUR : vault absent ($REPO)"; exit 1; }

if [ -d .git/rebase-merge ] || [ -d .git/rebase-apply ] || [ -f .git/MERGE_HEAD ]; then
  log "ERREUR : rebase/merge en cours, à régler à la main"; exit 1
fi

# 1. Enregistrer les changements locaux (sans les fichiers de plus de 95 Mo)
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git diff --cached --name-only -z | while IFS= read -r -d '' f; do
    if [ -f "$f" ] && [ "$(stat -f%z "$f" 2>/dev/null || stat -c%s "$f")" -gt 99614720 ]; then
      git reset -q -- "$f"; log "ALERTE gros fichier retiré (> 95 Mo) : $f"
    fi
  done
  git diff --cached --quiet || { git commit -q -m "$MSG" && log "commit : $MSG"; }
fi

# 2. Récupérer ce qui a changé sur GitHub
git fetch -q origin "$BRANCHE" 2>>"$LOG" || { log "fetch ÉCHEC (réseau ou accès ?)"; exit 1; }

if [ "$(git rev-list --count HEAD..origin/$BRANCHE)" -gt 0 ]; then
  if ! git pull -q --rebase --autostash origin "$BRANCHE" >>"$LOG" 2>&1; then
    git rebase --abort >/dev/null 2>&1
    log "ERREUR : conflit avec GitHub, à régler à la main (git pull --rebase)"
    exit 1
  fi
  log "récupéré depuis GitHub"
fi

# 3. Envoyer
if [ "$(git rev-list --count origin/$BRANCHE..HEAD)" -gt 0 ]; then
  if git push -q origin "HEAD:$BRANCHE" >>"$LOG" 2>&1; then
    log "envoyé sur GitHub"
  else
    log "push ÉCHEC (accès en écriture ?)"; exit 1
  fi
fi

log "ok"
