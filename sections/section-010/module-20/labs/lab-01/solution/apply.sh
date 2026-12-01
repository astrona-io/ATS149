#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-149-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/files-149-010-02-01
student_bash "cd '$workspace' && mkdir -p archive/2026-11 && mv inbox/flight-log-* archive/2026-11/"
student_bash "cd '$workspace' && mkdir -p backup && cp inbox/crew-roster.txt backup/"
student_bash "cd '$workspace' && rm inbox/*.tmp"
