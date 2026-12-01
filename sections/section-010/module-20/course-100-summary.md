# Summary

A handful of commands do most of the work with files:

- `mkdir` creates a folder; `mkdir -p` creates every missing folder on the path.
- `touch` creates an empty file; `echo "text" > file` writes text into a file and replaces what was there.
- `ls -l` shows type, permissions, owner, group, size, date and name; `cat` prints a file.
- `cp` copies a file; `cp -r` copies a folder with everything in it.
- `mv` moves a file or folder, and renames it when the destination is a new name in the same folder.
- `rm` removes files, `rmdir` removes empty folders and `rm -r` removes a folder with its contents.

`cp`, `mv` and `rm` do not ask before they replace or remove a file, and `rm` has no undo. The option `-i` makes them ask.

The wildcards `*` (any characters) and `?` (one character) select a group of files. The shell replaces the pattern before the command runs, so `echo` shows what a pattern matches before you use it with `rm`.

<!-- astrona:playground:destroy -->
