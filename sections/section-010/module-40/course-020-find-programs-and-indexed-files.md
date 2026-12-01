# Find Programs And Indexed Files

`find` reads the disk on every search. Two other questions need other tools: which program runs when you type a command, and where on the whole system a file is, answered in a fraction of a second.

## Which program runs

When you type a command, the shell looks for a program with that name in the folders listed in the variable `PATH`, in order, and runs the first match. `which` shows the path of that program:

```sh
which nano
```

```text
/usr/bin/nano
```

`which -a` lists every match in `PATH`, not only the first:

```sh
which -a nano
```

```text
/usr/bin/nano
/bin/nano
```

Both lines are the same file, because `/bin` is a link to `/usr/bin`.

## Commands that are not programs

Some commands are built into the shell. They have no file, so `which` prints nothing and fails:

```sh
which cd
```

`type` is a bash builtin that knows about every kind of command:

```sh
type cd
```

```text
cd is a shell builtin
```

`type` also shows aliases, short names that the shell expands into a longer command. In an interactive Ubuntu shell, `ls` is an alias:

```sh
type ls
```

```text
ls is aliased to `ls --color=auto'
```

`type -a ls` lists the alias and every program called `ls` in `PATH`.

## Search the whole system with locate

`locate` searches a database of file names instead of the disk, so it answers at once. Ubuntu provides it in the package `plocate`. Search for a name:

```sh
locate thruster.log
```

```text
/home/student/hangar/bay-2/parts/thruster.log
```

`locate` matches any part of the path, and `-i` ignores case:

```sh
locate -i FLIGHT-PLAN
```

```text
/home/student/hangar/bay-1/flight-plan.txt
```

## Refresh the database

The database is rebuilt once a day by a timer. A file created after the last rebuild is missing. Create one and search for it:

```sh
touch hangar/bay-1/new.txt
locate new.txt
```

`locate` prints nothing. `updatedb` rebuilds the database; it reads the whole disk, so it needs `sudo`:

```sh
sudo updatedb
locate new.txt
```

```text
/home/student/hangar/bay-1/new.txt
```

Remove the practice file again. `locate` keeps listing it until the next `updatedb`:

```sh
rm hangar/bay-1/new.txt
```

## find or locate

Use `locate` when you know part of the name and want an answer from the whole system. Use `find` when the file may be new, or when you need tests on type, size or age.

> [!TIP]
> **Why this matters for cloud native:** `which kubectl` and `type -a kubectl` settle which of two installed `kubectl` versions runs, a common cause of version mismatch errors. Container images rarely have `locate` or its database, so inside a container you use `find`; on a node or a workstation, `locate` finds a kubeconfig or a certificate quickly.

You can now show which program a command runs with `which` and `type`, and search the whole system with `locate` after `updatedb`.

> [!NOTE]
> On Fedora and RHEL, install `locate` with `sudo dnf install plocate` (Fedora) or `sudo dnf install mlocate` (RHEL 9). `which` comes from its own package there; install it with `sudo dnf install which` when it is missing.

## Common pitfalls

> [!WARNING]
> - `which` prints nothing for builtins and aliases. Use `type`.
> - `locate` does not see files created since the last `updatedb`, and still lists removed ones.
> - Without `sudo`, `updatedb` fails, because it must read every folder.
