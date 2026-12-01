# Guided Practice: Working With Files

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. Your home folder holds the folder `cargo` with the files `manifest-01.txt`, `manifest-02.txt`, `manifest-03.txt`, `crate.tmp` and `pallet.tmp`. The `tree` command is installed.

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
```

## Things to try

1. Create `crew/logs/2026` with `mkdir -p` and a file with `touch`, then read `ls -l crew`.
2. Write a line into a file with `echo ... >` and print it with `cat`.
3. Copy a file with `cp`, a folder with `cp -r`, and move or rename with `mv`.
4. Remove files and folders with `rm`, `rmdir` and `rm -r`.
5. In `cargo`, list `*.tmp` and `manifest-0?.txt`, and run `echo rm *.tmp` before you remove anything.

## Clean up

Remove your practice folder with `rm -r ~/crew`. The playground is removed when you finish the module.
