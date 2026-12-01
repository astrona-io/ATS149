# Archive, Back Up And Clean An Inbox Folder — Solution

You solve this lab with `mkdir -p`, `mv`, `cp`, `rm` and wildcards. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash` and move into the workspace:

```sh
bash
cd ~/files-149-010-02-01
ls inbox
```

```text
crew-roster.txt
flight-log-2026-11-28.txt
flight-log-2026-11-29.txt
flight-log-2026-11-30.txt
old-notes.tmp
scratch.tmp
```

## Step 2: archive the flight logs (check `archive-logs`)

`archive` does not exist yet, so create both folders with `mkdir -p`:

```sh
mkdir -p archive/2026-11
```

Check what the wildcard matches before you move anything:

```sh
echo mv inbox/flight-log-* archive/2026-11/
```

```text
mv inbox/flight-log-2026-11-28.txt inbox/flight-log-2026-11-29.txt inbox/flight-log-2026-11-30.txt archive/2026-11/
```

Exactly the three logs. Run the move:

```sh
mv inbox/flight-log-* archive/2026-11/
```

## Step 3: back up the crew roster (check `backup-copy`)

`cp` keeps the original in place:

```sh
mkdir backup
cp inbox/crew-roster.txt backup/
cat backup/crew-roster.txt
```

```text
Commander: Ada Vance
Pilot: Rui Okafor
Engineer: Mira Holt
```

## Step 4: remove the temporary files (check `remove-temp`)

Check the pattern first:

```sh
echo rm inbox/*.tmp
```

```text
rm inbox/old-notes.tmp inbox/scratch.tmp
```

```sh
rm inbox/*.tmp
```

Check the result:

```sh
ls archive/2026-11 backup inbox
```

```text
archive/2026-11:
flight-log-2026-11-28.txt
flight-log-2026-11-29.txt
flight-log-2026-11-30.txt

backup:
crew-roster.txt

inbox:
crew-roster.txt
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To undo the work on your own machine, move the logs back with `mv archive/2026-11/* inbox/` and remove the new folders with `rm -r archive backup`. Removed `.tmp` files cannot come back.

## Common pitfalls

> [!WARNING]
> - `mv inbox/flight-log-* archive/2026-11/` fails when `archive/2026-11` does not exist. Create it with `mkdir -p` first.
> - `mv` in place of `cp` in step 3 takes the roster out of `inbox`, and the check `backup-copy` fails.
> - `rm inbox/* .tmp`, with a space, removes the roster as well. Check every `rm` with `echo` first.
