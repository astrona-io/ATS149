# Guided Practice: Find Files And Links

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with `plocate` installed and its database up to date. You are logged in as the user `student`. Your home folder holds the tree `hangar`:

- `bay-1/flight-plan.txt`
- `bay-2/notes.txt` and `bay-2/parts/thruster.log`, a file of 2 MiB
- `bay-3/notes.txt` and `bay-3/old-report.txt`, last changed ten days ago

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
```

## Things to try

1. Search `hangar` with `find` by name, type, size and age.
2. Run `find / -name hostname 2>/dev/null`.
3. Compare `which nano`, `which cd` and `type cd`.
4. Run `locate thruster.log`, create a new file and see when `locate` finds it.
5. Create a link with `ln -s`, read it with `ls -l` and `readlink -f`, break it by renaming the target, and repair it.

## Clean up

Remove the links you created with `rm` and the link name, without a trailing slash. The playground is removed when you finish the module.
