#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-149-lab-010-04-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/links-149-010-04-01
quiet_login_message
ensure_packages nano plocate
new_workspace "$workspace"
sudo rm -rf /srv/archive
printf 'Docking codes: alpha-7, beta-3\n' | root_file /srv/archive/2024/q3/vault/docking-codes.txt
printf 'Notes about docking procedures.\n' | root_file /srv/archive/2024/q1/docking-notes.txt
printf 'Quarterly summary.\n' | root_file /srv/archive/2025/q2/summary.txt
printf 'Station log 2026-11-29\n' | root_file /srv/archive/logs/station-2026-11-29.log
printf 'Station log 2026-11-30\n' | root_file /srv/archive/logs/station-2026-11-30.log
sudo chmod -R a+rX /srv/archive
