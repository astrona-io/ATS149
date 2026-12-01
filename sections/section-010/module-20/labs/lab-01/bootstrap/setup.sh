#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-149-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/files-149-010-02-01
quiet_login_message
new_workspace "$workspace"
for day in 28 29 30; do
  printf 'Flight log for 2026-11-%s: all systems nominal.\n' "$day" |
    student_file "$workspace/inbox/flight-log-2026-11-$day.txt"
done
student_file "$workspace/inbox/crew-roster.txt" <<'FILE'
Commander: Ada Vance
Pilot: Rui Okafor
Engineer: Mira Holt
FILE
printf 'Old notes from the last shift.\n' | student_file "$workspace/inbox/old-notes.tmp"
printf 'Scratch work.\n' | student_file "$workspace/inbox/scratch.tmp"
