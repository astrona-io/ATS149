#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-149-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/edit-149-010-03-01
student_bash "cd '$workspace' && sed -i 's/^mode=standby$/mode=active/' station.conf"
student_bash "cd '$workspace' && sed -i '/^debug=true$/d' station.conf"
student_bash "cd '$workspace' && echo 'Docking at 14:00' > crew-note.txt"
