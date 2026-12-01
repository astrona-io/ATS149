# Wildcards

Moving three log files one by one is fine; moving three hundred is not. Wildcards let you name a group of files by a pattern, and every command you have learned accepts them.

Work in the `cargo` folder of your playground:

```sh
cd ~/cargo
ls
```

```text
crate.tmp
manifest-01.txt
manifest-02.txt
manifest-03.txt
pallet.tmp
```

## The star and the question mark

A wildcard is a special character in a file name pattern. The shell, not the command, replaces the pattern with the list of file names that match it. The two common wildcards are:

- `*` matches any number of characters, also none.
- `?` matches exactly one character.

List every file that ends in `.tmp`:

```sh
ls *.tmp
```

```text
crate.tmp
pallet.tmp
```

List the manifests with `?` in place of the last digit:

```sh
ls manifest-0?.txt
```

```text
manifest-01.txt
manifest-02.txt
manifest-03.txt
```

## See what a pattern matches before you use it

Because the shell replaces the pattern first, `echo` shows you the exact command that will run. Do this before every `rm` with a wildcard:

```sh
echo rm *.tmp
```

```text
rm crate.tmp pallet.tmp
```

## Move and remove a group of files

Create an archive folder and move all manifests into it with one command:

```sh
mkdir -p archive
mv manifest-* archive/
ls
```

```text
archive
crate.tmp
pallet.tmp
```

Now remove the temporary files, which `echo` showed are only two:

```sh
rm *.tmp
ls
```

```text
archive
```

## Undo

Move the manifests back and create the temporary files again, so the folder looks as it did at the start:

```sh
mv archive/* .
rmdir archive
touch crate.tmp pallet.tmp
```

> [!TIP]
> **Why this matters for Cloud Native:** Wildcards appear all over Cloud Native work: `kubectl apply -f manifests/` works on a folder, but in the shell `cat *.yaml` or `cp *.yaml backup/` handles many manifests at once. A `.dockerignore` file uses the same `*` patterns to keep files out of an image.

You can now select groups of files with `*` and `?`, check a pattern with `echo` before you use it, and move or remove many files with one command.

> [!NOTE]
> Fedora and RHEL use bash too, so wildcards work the same way.

## Common pitfalls

> [!WARNING]
> - `rm * .tmp` with a space removes every file in the folder, and then fails on `.tmp`. Check with `echo` first.
> - `*` does not match names that start with a dot, such as `.bashrc`.
> - When no file matches, bash passes the pattern unchanged, and the command fails with `No such file or directory`.
