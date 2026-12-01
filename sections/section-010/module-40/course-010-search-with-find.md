# Search With find

`find` walks through a folder and every folder below it, and prints each path that matches your tests. It reads the disk while it searches, so it always sees the current state, and it can test far more than the name.

Start `bash` first if your prompt is only `$`, and go home with `cd`.

## Walk a tree

`find` takes a starting folder first, then tests. With no test it prints every path below the folder:

```sh
find hangar
```

```text
hangar
hangar/bay-1
hangar/bay-1/flight-plan.txt
hangar/bay-2
hangar/bay-2/parts
hangar/bay-2/parts/thruster.log
hangar/bay-2/notes.txt
hangar/bay-3
hangar/bay-3/notes.txt
hangar/bay-3/old-report.txt
```

The order is the order of the folders on disk, so it can differ on your playground.

## Search by name

`-name` keeps the paths whose last part matches a name:

```sh
find hangar -name notes.txt
```

```text
hangar/bay-2/notes.txt
hangar/bay-3/notes.txt
```

`-name` accepts the wildcards `*` and `?`. Put the pattern in quotes, so `find` gets the pattern and not a list the shell made from the current folder:

```sh
find hangar -name "*.log"
```

```text
hangar/bay-2/parts/thruster.log
```

`-name` is case sensitive. `-iname` ignores case, so `find hangar -iname NOTES.TXT` finds both `notes.txt` files.

## Search by type

`-type d` keeps folders and `-type f` keeps ordinary files. `-type l` keeps symbolic links, small files that hold the path of another file.

```sh
find hangar -type d
```

```text
hangar
hangar/bay-1
hangar/bay-2
hangar/bay-2/parts
hangar/bay-3
```

## Search by size and age

`-size +1M` keeps files bigger than 1 MiB; `-size -10k` would keep files smaller than 10 KiB. When you give two tests, a path must pass both:

```sh
find hangar -type f -size +1M
```

```text
hangar/bay-2/parts/thruster.log
```

`-mtime` tests the time of the last change, in days. `-mtime +7` keeps files changed more than seven days ago, and `-mtime -1` keeps files changed in the last day:

```sh
find hangar -mtime +7
```

```text
hangar/bay-3/old-report.txt
```

## Search the whole system

Start at `/` to search everywhere. As `student`, you may not read every folder, and `find` reports each one it cannot enter:

```text
find: ‘/proc/tty/driver’: Permission denied
```

`2>/dev/null` sends those error messages to `/dev/null`, a device file that throws away everything written to it:

```sh
find / -name hostname 2>/dev/null
```

```text
/etc/hostname
/proc/sys/kernel/hostname
/usr/bin/hostname
/usr/share/doc/hostname
```

A search from `/` reads the whole disk and can take a while. Start in the folder that is most likely to hold the file, such as `/etc` or `/var/log`.

`find` only reads; there is nothing to undo.

> [!TIP]
> **Why this matters for cloud native:** On a Kubernetes node, `find /var/log/pods -name "*.log" -mtime -1` lists the container logs of the last day, and `find /etc/kubernetes -type f` shows every file the control plane reads. In a container image you did not build, `find / -name "*.conf" 2>/dev/null` tells you where the application keeps its settings.

You can now search a folder tree with `find` by name, type, size and age, and hide the permission errors of a search from `/`.

> [!NOTE]
> Fedora and RHEL ship the same GNU `find` with the same tests.

## Common pitfalls

> [!WARNING]
> - The starting folder comes first: `find hangar -name notes.txt`, not `find -name notes.txt hangar`.
> - Without quotes, `find . -name *.log` breaks as soon as the current folder holds a `.log` file, because the shell replaces the pattern first.
> - `-name` matches the whole last part of the path. `-name notes` does not find `notes.txt`; use `-name "notes*"`.
