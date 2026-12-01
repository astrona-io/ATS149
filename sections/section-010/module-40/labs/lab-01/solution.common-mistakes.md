---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red.

## docking-path.txt holds a relative path

`find .` or `find archive` prints paths relative to where it started. Start the search at `/srv/archive`, so the output is absolute.

## nano-path.txt holds a sentence or nothing

`type nano` prints a sentence such as `nano is /usr/bin/nano`, not a path. Use `which nano > nano-path.txt`.

## current-log is a copy, not a link

`cp` creates an ordinary file. `ls -l current-log` must start with `l`. Remove the copy with `rm current-log` and create the link with `ln -s`.

## current-log is broken or points at the older log

`readlink -f current-log` must print `/srv/archive/logs/station-2026-11-30.log`. Replace the link with `ln -sf /srv/archive/logs/station-2026-11-30.log current-log`.
