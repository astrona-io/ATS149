# Create And List Files

Before you can copy or move anything, you need files and folders to work with. This part creates a small tree in your home folder and shows how to read what `ls -l` tells you about it.

Start `bash` first if your prompt is only `$`, and go to your home folder with `cd`.

## Create a folder

`mkdir` (make directory) creates a folder. Create a folder called `crew`:

```sh
mkdir crew
```

`mkdir` prints nothing when it works. Most Linux commands are quiet on success and only speak when something goes wrong. Check the result with `ls -ld`, which shows the folder itself in the long format:

```sh
ls -ld crew
```

```text
drwxr-xr-x 2 student student 6 Dec  1 12:04 crew
```

Run the same `mkdir` again and you get an error, because the folder exists:

```sh
mkdir crew
```

```text
mkdir: cannot create directory ‘crew’: File exists
```

## Create a folder inside a new folder

`mkdir` creates one folder at a time, and the folder above it must already exist. The option `-p` (parents) creates every missing folder on the path, and stays quiet when a folder already exists:

```sh
mkdir -p crew/logs/2026
```

`ls -R` lists a folder and, recursively, every folder inside it:

```sh
ls -R crew
```

```text
crew:
logs

crew/logs:
2026

crew/logs/2026:
```

## Create a file

`touch` creates an empty file, or updates the time stamp of a file that exists:

```sh
touch crew/notes.txt
```

## Read the long listing

`ls -l` lists the contents of a folder in the long format, one line per entry:

```sh
ls -l crew
```

```text
total 0
drwxr-xr-x 3 student student 18 Dec  1 12:04 logs
-rw-r--r-- 1 student student  0 Dec  1 12:04 notes.txt
```

Read one line from left to right:

- The first character is the type: `d` for a directory, `-` for an ordinary file, `l` for a symbolic link.
- The next nine characters are the permissions: who may read, write and run the file.
- `student student` are the owner and the group of the file.
- The number before the date is the size in bytes. `notes.txt` is empty, so its size is `0`.
- Then come the date and time of the last change, and the name.

The first line, `total`, is the disk space the entries use, in blocks of 1 KiB. Your sizes and dates differ from the ones shown here.

## Write text into a file

`echo` prints its arguments. The `>` sign sends that output into a file instead of the screen. If the file exists, `>` replaces all its text:

```sh
echo "Check the airlock." > crew/notes.txt
```

`cat` prints the text of a file:

```sh
cat crew/notes.txt
```

```text
Check the airlock.
```

Run `ls -l crew` again. The size of `notes.txt` is now `19`: 18 characters and the invisible line end that `echo` adds.

```text
total 4
drwxr-xr-x 3 student student 18 Dec  1 12:04 logs
-rw-r--r-- 1 student student 19 Dec  1 12:04 notes.txt
```

To remove the practice folder now, run `rm -r crew`. `rm -r` deletes a folder with everything inside it, and there is no undo.

> [!TIP]
> **Why this matters for cloud native:** A `Dockerfile` runs `mkdir -p /app/data` to prepare folders in an image, and many container entrypoint scripts create files with `echo ... >` before they start the application. When you debug a container, `ls -l` is the first command that tells you whether a file exists, how big it is and who owns it.

You can now create folders with `mkdir` and `mkdir -p`, create files with `touch` and `echo >`, print them with `cat`, and read each column of `ls -l`.

> [!NOTE]
> Fedora and RHEL use the same commands with the same options.

## Common pitfalls

> [!WARNING]
> - `>` replaces the whole file without asking. Use `>>` to add a line at the end instead.
> - `mkdir a/b/c` fails when `a/b` does not exist. Add `-p`.
> - `touch` on a file that exists does not empty it. It only changes its time stamp.
