#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
test -f /home/student/drills/station.conf && command -v vim && command -v nano
