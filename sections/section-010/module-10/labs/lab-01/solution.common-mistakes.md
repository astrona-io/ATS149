---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## config-folder.txt names /usr/etc or /etc/config

System-wide configuration files are directly in `/etc`. Run `echo /etc > config-folder.txt`.

## log-folder.txt names /log or /var

Logs are in the folder `log` inside `/var`. Run `echo /var/log > log-folder.txt`.

## relative-path.txt starts at the workspace

`station/deck-2/bay-7/beacon.txt` is the path from the workspace, not from `station/deck-1`. Start with `..` to leave `deck-1`: `echo ../deck-2/bay-7/beacon.txt > relative-path.txt`.

## The answer files are in station/deck-1

The check reads the files in `~/layout-149-010-01-01`. Move them there with `mv *.txt ~/layout-149-010-01-01/` from `station/deck-1`, or write them again from the workspace.
