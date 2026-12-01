#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
test -f /home/student/cargo/manifest-03.txt && command -v tree
