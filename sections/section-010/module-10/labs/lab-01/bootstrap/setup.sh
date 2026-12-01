#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-149-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/layout-149-010-01-01
quiet_login_message
new_workspace "$workspace"
as_student mkdir -p "$workspace/station/deck-1" "$workspace/station/deck-2/bay-7"
student_file "$workspace/station/deck-2/bay-7/beacon.txt" <<'FILE'
Beacon 7 is online.
FILE
