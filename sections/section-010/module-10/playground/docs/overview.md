# Guided Practice: The Filesystem Layout

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. Your home folder holds the practice tree `station`, with the folders `deck-1` and `deck-2`, and the file `beacon.txt` in `station/deck-2/bay-7`.

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
```

## Things to try

1. List the root folder with `ls /` and print your current folder with `pwd`.
2. Move into `station/deck-1` with `cd`, then into `deck-2/bay-7` with a path that starts with `..`.
3. Print `beacon.txt` with `cat`, once with a relative path and once with its absolute path.
4. Go home with `cd`, then back with `cd -`.
5. Look at `/etc/hostname`, `/usr/bin/ls`, `/tmp` and `/bin` with `cat`, `ls` and `ls -ld`.

## Clean up

These steps change no files. Leave `bash` with `exit`. The playground is removed when you finish the module.
