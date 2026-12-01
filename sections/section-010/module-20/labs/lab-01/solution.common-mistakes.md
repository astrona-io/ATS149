---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red.

## The logs are in a file called 2026-11

When `archive/2026-11` does not exist and you move one file to it, `mv` renames the file to `2026-11`. Move it back with `mv archive/2026-11 inbox/flight-log-2026-11-28.txt` (use the right date), create the folder with `mkdir -p archive/2026-11` and move again.

## The roster was moved, not copied

`inbox/crew-roster.txt` is missing. Copy it back: `cp backup/crew-roster.txt inbox/`.

## A .tmp file is left

`ls inbox` still shows a `.tmp` file. Run `rm inbox/*.tmp` from the workspace, not from another folder.

## The roster was removed with the .tmp files

`rm inbox/* .tmp` removed everything in `inbox`. Copy the roster back from `backup` with `cp backup/crew-roster.txt inbox/`.
