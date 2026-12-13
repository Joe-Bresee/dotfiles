#!/usr/bin/env bash
#
# Open today's Obsidian journal note, creating it from the journal's template
# if it does not exist yet.
#
# Driven by the Journals plugin's URI handler, so the note comes from the
# journal's own template and picks up its `journal` / `journal-date`
# properties. Nothing is written if the note already exists.
#
# Usage:
#   obsidian-daily.sh              # today's Daily note
#   obsidian-daily.sh Weekly       # this week's Weekly note
#   obsidian-daily.sh Daily +1d    # tomorrow's Daily note
#
# Run from launchd by com.jkbresee.obsidian-daily.

set -euo pipefail

journal="${1:-Daily}"
when="${2:-today}"

log() { printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"; }

# The URI is delivered to a running Obsidian; launching first and giving the
# vault and its plugins time to load keeps the Journals handler registered.
if ! pgrep -xq Obsidian; then
  log "Obsidian not running, launching"
  open -a Obsidian
  sleep 20
fi

uri="obsidian://journals?journal=${journal}&date=${when}&mode=tab&pinned=true"
log "opening ${uri}"
open "$uri"
