# Guided Practice: Edit Files With nano And vim

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with `nano` and `vim` installed. You are logged in as the user `student`. Your home folder holds the folder `drills` with the file `station.conf`:

```text
name=starport
port=8080
mode=standby
```

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
```

## Things to try

1. Copy `station.conf` to `station.conf.bak`, open the file with `nano`, change `standby` to `active`, save with Ctrl+O and leave with Ctrl+X.
2. Open the file with `vim`, insert a line with `i`, go back with Esc and save with `:wq`.
3. In `vim`, delete a line with `dd`, bring it back with `u`, and leave without saving with `:q!`.
4. Run `vimtutor` for a longer practice lesson.

## Clean up

Put the original file back with `mv station.conf.bak station.conf`. The playground is removed when you finish the module.
