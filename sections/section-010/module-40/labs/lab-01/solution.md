# Find A File, A Program And Link The Newest Log — Solution

You solve this lab with `find`, `which` and `ln -s`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: move into the workspace

```sh
bash
cd ~/links-149-010-04-01
```

## Step 2: find docking-codes.txt (check `found-path`)

Start the search at `/srv/archive`. Because the starting folder is an absolute path, `find` prints absolute paths:

```sh
find /srv/archive -name docking-codes.txt
```

```text
/srv/archive/2024/q3/vault/docking-codes.txt
```

One match. Run the same search again and send its output into the answer file:

```sh
find /srv/archive -name docking-codes.txt > docking-path.txt
```

## Step 3: the path of nano (check `program-path`)

```sh
which nano > nano-path.txt
cat nano-path.txt
```

```text
/usr/bin/nano
```

## Step 4: link the newest log (check `log-link`)

List the logs. The newest has the latest date in its name:

```sh
ls /srv/archive/logs
```

```text
station-2026-11-29.log
station-2026-11-30.log
```

Create the link with an absolute target, so it works from anywhere:

```sh
ln -s /srv/archive/logs/station-2026-11-30.log current-log
ls -l current-log
```

```text
lrwxrwxrwx 1 student student 40 Dec  1 12:11 current-log -> /srv/archive/logs/station-2026-11-30.log
```

```sh
readlink -f current-log
```

```text
/srv/archive/logs/station-2026-11-30.log
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up on your own machine, run `rm current-log docking-path.txt nano-path.txt`. `rm current-log` removes only the link, not the log.

## Common pitfalls

> [!WARNING]
> - `find . -name docking-codes.txt` from the workspace searches the wrong folder. Start at `/srv/archive`.
> - `ln -s current-log /srv/archive/logs/...` has the arguments the wrong way round. The target comes first.
> - A relative target such as `station-2026-11-30.log` is read from the workspace, where no such file exists, and the link is broken.
