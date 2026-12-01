---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red.

## station.conf holds :wq or stray letters

You typed in insert mode, or typed commands in normal mode. Open the file again, delete the wrong text, press Esc and save with `:wq`. When the file is beyond repair, close `vim` with `:q!` and start over.

## The change is not saved

`cat station.conf` still shows `mode=standby` or `debug=true`. The editor was closed without saving. Make the change again and save with Ctrl+O in `nano` or `:wq` in `vim`.

## A line is gone

`dd` deleted the wrong line, for example `port=8080`. Press `u` before you save, or add the line back by hand. The check needs `name=starport` and `port=8080` in the file.

## crew-note.txt is in the wrong folder

The check reads `~/edit-149-010-03-01/crew-note.txt`. Run `cd ~/edit-149-010-03-01` before `nano crew-note.txt`.
