#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-149-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/layout-149-010-01-01
student_bash "cd '$workspace' && echo /etc > config-folder.txt"
student_bash "cd '$workspace' && echo /var/log > log-folder.txt"
student_bash "cd '$workspace' && echo ../deck-2/bay-7/beacon.txt > relative-path.txt"
