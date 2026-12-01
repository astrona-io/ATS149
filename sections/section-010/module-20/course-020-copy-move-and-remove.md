# Copy, Move And Remove

Copy a file before you change it, and you can always go back. Move a file and it changes its place or its name. Remove a file and it is gone. This part shows the three commands, and why `rm` deserves care.

The examples work in a practice folder `crew` in your home folder. It holds the empty folder `logs/2026` and the file `notes.txt` with one line of text. Create it if you do not have it yet:

```sh
mkdir -p ~/crew/logs/2026
echo "Check the airlock." > ~/crew/notes.txt
```

Then move into it:

```sh
cd ~/crew
```

![Diagram: cp keeps the source and adds a copy; mv takes the file away from its old place](images/copy-and-move.svg)

## Copy a file

`cp` (copy) takes the file to copy, the source, and the place for the copy, the destination:

```sh
cp notes.txt notes-copy.txt
ls
```

```text
logs
notes-copy.txt
notes.txt
```

Both files now hold the same text. If the destination exists, `cp` replaces it without asking.

## Move or rename a file

`mv` (move) works like `cp`, but the source disappears. When the destination is a folder, the file moves into it:

```sh
mv notes-copy.txt logs/
ls
```

```text
logs
notes.txt
```

```sh
ls logs
```

```text
2026
notes-copy.txt
```

Linux has no separate rename command. Renaming is a move inside the same folder:

```sh
mv logs/notes-copy.txt logs/old-notes.txt
ls logs
```

```text
2026
old-notes.txt
```

## Copy a folder

`cp` copies files, not folders. Try to copy the `logs` folder:

```sh
cp logs logs-backup
```

```text
cp: -r not specified; omitting directory 'logs'
```

The option `-r` (recursive) copies a folder and everything inside it:

```sh
cp -r logs logs-backup
```

`tree` draws a folder and its contents as a tree:

```sh
tree
```

```text
.
├── logs
│   ├── 2026
│   └── old-notes.txt
├── logs-backup
│   ├── 2026
│   └── old-notes.txt
└── notes.txt

5 directories, 3 files
```

`mv` moves a whole folder without any option.

## Remove files and folders

`rm` (remove) deletes files. There is no trash bin and no undo: a removed file is gone.

```sh
rm logs/old-notes.txt
ls logs
```

```text
2026
```

`rmdir` removes a folder, but only an empty one:

```sh
rmdir logs-backup
```

```text
rmdir: failed to remove 'logs-backup': Directory not empty
```

That refusal protects you. `rm -r` removes a folder with everything inside it:

```sh
rm -r logs-backup
ls
```

```text
logs
notes.txt
```

`logs` holds only the empty folder `2026`, so `rmdir` can remove both, inner folder first:

```sh
rmdir logs/2026
rmdir logs
```

The option `-i` (interactive) makes `rm` ask before each file. Answer `n` to keep the file:

```sh
rm -i notes.txt
```

```text
rm: remove regular file 'notes.txt'? n
```

## Clean up

Remove the whole practice folder and go back home:

```sh
cd ~
rm -r crew
```

> [!TIP]
> **Why this matters for Cloud Native:** `COPY` in a `Dockerfile` and `kubectl cp` both work like `cp`. Before you edit a configuration file on a node, `cp kubelet.conf kubelet.conf.bak` gives you a way back. A careless `rm -r` in a script or a container can delete data that has no other copy, so check the path before you press Enter.

You can now copy files and folders with `cp` and `cp -r`, move and rename with `mv`, and remove with `rm`, `rmdir` and `rm -r`.

> [!NOTE]
> Fedora and RHEL set `rm`, `cp` and `mv` as aliases for `rm -i`, `cp -i` and `mv -i` for the `root` user, so they ask before they remove or replace a file. Ubuntu does not.

## Common pitfalls

> [!WARNING]
> - `rm` has no undo. Run `ls` with the same path first to see what it will remove.
> - `cp` and `mv` replace a destination file that exists, without asking. Add `-i` to be asked first.
> - `rm -r /` or `rm -r ~` deletes everything you can write to. Never run `rm -r` with a path you have not checked.
> - `mv a b` renames `a` to `b` when `b` does not exist, and moves `a` into `b` when `b` is a folder.
