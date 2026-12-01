# Symbolic Links

Sometimes one file must be reachable under two names: a short name in your home folder for a file deep in a tree, or a fixed name such as `current.log` that always points at the newest log. A symbolic link does this without copying anything.

## What a symbolic link is

A symbolic link, or symlink, is a small file whose only content is a path, the target. When a program opens the link, Linux follows the path and opens the target instead. The link and the target are two separate files: change the target and the link shows the change; remove the link and the target stays.

![Diagram: the symbolic link plan in the home folder holds the path hangar/bay-1/flight-plan.txt and leads to that file](images/symbolic-link.svg)

## Create a link

`ln -s` (link, symbolic) takes the target first and the name of the new link second. From your home folder:

```sh
ln -s hangar/bay-1/flight-plan.txt plan
```

`ls -l` shows a link with the type `l` and an arrow to its target:

```sh
ls -l plan
```

```text
lrwxrwxrwx 1 student student 28 Dec  1 12:09 plan -> hangar/bay-1/flight-plan.txt
```

The size, 28, is the length of the target path. Reading the link reads the target:

```sh
cat plan
```

```text
Route: Mars orbit
```

## Read where a link points

`readlink` prints the target exactly as it is stored. `readlink -f` follows it to the full absolute path:

```sh
readlink plan
```

```text
hangar/bay-1/flight-plan.txt
```

```sh
readlink -f plan
```

```text
/home/student/hangar/bay-1/flight-plan.txt
```

## Relative or absolute target

A relative target is read from the folder that holds the link, not from the folder you were in when you created it. The link `plan` is in `/home/student`, so `hangar/bay-1/flight-plan.txt` works. A link that may move, or that lives in another folder than you, is safer with an absolute target. Links work for folders too:

```sh
ln -s /home/student/hangar/bay-2/parts parts
ls parts/
```

```text
thruster.log
```

## Broken links

The link stores only a path. Rename the target and the link points at nothing:

```sh
mv hangar/bay-1/flight-plan.txt hangar/bay-1/route.txt
cat plan
```

```text
cat: plan: No such file or directory
```

`ls -l plan` still shows the link with its old target. This is a broken link, or dangling link. `find -xtype l` lists the broken links below a folder:

```sh
find ~ -xtype l
```

```text
/home/student/plan
```

Put the target back and the link works again:

```sh
mv hangar/bay-1/route.txt hangar/bay-1/flight-plan.txt
cat plan
```

```text
Route: Mars orbit
```

## Change a link

`ln -s` refuses to replace a name that exists:

```sh
ln -s hangar/bay-3/notes.txt plan
```

```text
ln: failed to create symbolic link 'plan': File exists
```

`-f` (force) replaces the old link:

```sh
ln -sf hangar/bay-3/notes.txt plan
ls -l plan
```

```text
lrwxrwxrwx 1 student student 22 Dec  1 12:09 plan -> hangar/bay-3/notes.txt
```

## Remove a link

`rm` on a link removes the link, not the target:

```sh
rm plan parts
ls hangar/bay-2/parts
```

```text
thruster.log
```

Name the link without a trailing slash. `rm -r parts/` follows the link into the target folder and deletes the files inside it, then fails on the link itself.

`ln` without `-s` creates a hard link, a second name for the same data on disk. This course uses symbolic links only.

> [!TIP]
> **Why this matters for Cloud Native:** Kubernetes uses symbolic links everywhere. The container log files in `/var/log/containers` are links into `/var/log/pods`. A mounted ConfigMap or Secret is a folder of links that point into a hidden `..data` folder, so the kubelet can swap all files at once by changing one link. `/etc/alternatives` and the `/bin -> usr/bin` link of Ubuntu work the same way.

You can now create a symbolic link with `ln -s`, read it with `ls -l` and `readlink`, find and repair broken links, change a link with `ln -sf` and remove it with `rm`.

> [!NOTE]
> Fedora and RHEL use the same `ln`, `readlink` and `find -xtype l`.

## Common pitfalls

> [!WARNING]
> - `ln -s` takes the target first and the link name second, like `cp`.
> - A relative target is read from the folder of the link. `ln -s flight-plan.txt ../../x` creates a link `x` that looks for `flight-plan.txt` next to itself, and is broken.
> - Moving or renaming the target breaks every link to it.
