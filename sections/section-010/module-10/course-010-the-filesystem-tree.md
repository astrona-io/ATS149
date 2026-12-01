# The Filesystem Tree

Every command that works on a file needs to know where that file is. Linux answers this with one tree of folders and a path that leads to each file. This part shows how the tree is built and how you move through it.

Start `bash` first if your prompt is only `$`.

## The root of the tree

The filesystem is the way the operating system stores files and folders on a disk. A folder is also called a directory; the two words mean the same thing, and Linux commands often use "directory". In Linux, all folders form one tree, the filesystem tree. The top of the tree is the root folder, written as a single slash: `/`. Every other folder sits inside `/`, or inside a folder that is inside `/`.

List the folders in the root folder with `ls /`:

```sh
ls /
```

```text
bin
boot
dev
etc
home
lib
media
mnt
opt
proc
root
run
sbin
srv
sys
tmp
usr
var
```

The output on your playground prints these names side by side, and it can show a few more entries, such as `lost+found`. The names are the same on almost every Linux system. Each of these folders has a fixed job.

![Diagram: the filesystem tree from / down to /home/student/station](images/filesystem-tree.svg)

## Paths

A path is the name of a file or folder together with the folders that lead to it, separated by `/`. The path `/home/student/station/deck-2/bay-7/beacon.txt` means: start at the root, go into `home`, then `student`, then `station`, `deck-2` and `bay-7`, and there is the file `beacon.txt`.

The folder you are in right now is the current working directory. `pwd` (print working directory) shows it:

```sh
pwd
```

```text
/home/student
```

A new shell starts in your home folder, the folder that belongs to your user. For the user `student`, that is `/home/student`.

## Absolute and relative paths

There are two kinds of path. An absolute path starts with `/` and always means the same place, wherever you are. A relative path does not start with `/`; the shell reads it from the current working directory.

`cd` (change directory) moves you to another folder. Move into `station/deck-1` with a relative path, then check where you are:

```sh
cd station/deck-1
pwd
```

```text
/home/student/station/deck-1
```

Three short names help you write relative paths:

- `.` is the current folder.
- `..` is the parent folder, the folder one level up.
- `~` is your home folder. The shell replaces it with `/home/student` before the command runs.

From `deck-1`, the file `beacon.txt` is one level up and then down into `deck-2/bay-7`. Move there with `..`:

```sh
cd ../deck-2/bay-7
pwd
```

```text
/home/student/station/deck-2/bay-7
```

Read the file with `cat`, which prints the text of a file:

```sh
cat beacon.txt
```

```text
Beacon 7 is online.
```

The same file has the absolute path `/home/student/station/deck-2/bay-7/beacon.txt`. Both paths name the same file; the relative one is only shorter from here.

## Move back

`cd` with no argument, or `cd ~`, takes you home from anywhere. `cd -` takes you back to the folder you were in before, and prints its name:

```sh
cd
pwd
```

```text
/home/student
```

```sh
cd /etc
cd -
```

```text
/home/student
```

`cd` changes nothing on the disk. It only changes the current working directory of your shell.

> [!TIP]
> **Why this matters for cloud native:** Container images use the same tree. A `Dockerfile` names absolute paths such as `/app` or `/etc/nginx/nginx.conf`, and a Kubernetes volume is mounted at an absolute path inside the container. When `kubectl exec` opens a shell in a container, `pwd` and `cd` work just as they do here.

You now know that Linux has one tree that starts at `/`, that a path leads through the folders to a file, and how `pwd`, `cd`, `.`, `..` and `~` move you through the tree.

> [!NOTE]
> Fedora and RHEL use the same tree, the same paths and the same `cd` and `pwd` commands.

## Common pitfalls

> [!WARNING]
> - Paths are case sensitive. `Station` and `station` are two different names.
> - A relative path depends on where you are. If `cd station` fails, run `pwd` and check that you are in the folder you think you are in.
> - A folder name with a space needs quotes: `cd "flight logs"`. Without them, the shell reads two arguments.
> - The root folder `/` and the home folder of the user `root`, `/root`, are two different folders.
