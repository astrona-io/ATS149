#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
test -f /home/student/station/deck-2/bay-7/beacon.txt
