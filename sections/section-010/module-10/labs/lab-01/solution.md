# Name Folders And Paths In The Filesystem Tree — Solution

You solve this lab with the standard folders of the filesystem and a relative path with `..`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash` and move into the workspace:

```sh
bash
cd ~/layout-149-010-01-01
ls
```

```text
station
```

```sh
ls station
```

```text
deck-1
deck-2
```

## Step 2: the folder of the configuration files (check `config-folder`)

System-wide configuration files live in `/etc`. `echo` prints its argument, and `>` sends that output into a new file:

```sh
echo /etc > config-folder.txt
```

## Step 3: the folder of the log files (check `log-folder`)

Log files live in `/var/log`:

```sh
echo /var/log > log-folder.txt
```

## Step 4: a relative path to beacon.txt (check `relative-path`)

From `station/deck-1`, go one level up with `..` to `station`, then down into `deck-2/bay-7`. Test the path before you save it. Move into `deck-1` and print the file through the path:

```sh
cd station/deck-1
cat ../deck-2/bay-7/beacon.txt
```

```text
Beacon 7 is online.
```

The path works. Go back to the workspace with `cd -`, and save the path:

```sh
cd -
echo ../deck-2/bay-7/beacon.txt > relative-path.txt
```

Check all three files:

```sh
cat config-folder.txt log-folder.txt relative-path.txt
```

```text
/etc
/var/log
../deck-2/bay-7/beacon.txt
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up on your own machine, remove the three answer files with `rm`.

## Common pitfalls

> [!WARNING]
> - `relative-path.txt` must not start with `/` or `~`. Those are absolute paths.
> - A relative path is read from the folder where it starts. `deck-2/bay-7/beacon.txt` is correct from `station`, but not from `station/deck-1`.
> - Save the answer files in the workspace, not in `station/deck-1`. After `cd station/deck-1`, run `cd -` before you save.
