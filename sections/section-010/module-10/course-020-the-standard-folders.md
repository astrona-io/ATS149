# The Standard Folders

When you log in to a server you have never seen, you still need to find its settings, its logs and its programs. You can, because almost every Linux system puts them in the same folders. The rules for these folders are written down in the Filesystem Hierarchy Standard (FHS), a document that Linux distributions follow.

## The folders and their jobs

The table lists the folders you meet most often. You do not need to learn them all at once; come back to the table when you need it.

| Folder | What it holds |
| --- | --- |
| `/etc` | System-wide configuration files: plain text settings for the system and its services. |
| `/home` | One home folder per user, such as `/home/student`. |
| `/root` | The home folder of the administrator user `root`. |
| `/var` | Data that changes while the system runs. `/var/log` holds the log files. |
| `/tmp` | Temporary files. Any user may write here, and the system clears it at boot. |
| `/usr` | Programs and their files. `/usr/bin` holds the commands every user runs, such as `ls` and `cp`. |
| `/usr/sbin` | Commands for system administration. |
| `/opt` | Extra software that does not come from the distribution. |
| `/srv` | Data that this server offers to others, such as the files of a website. |
| `/boot` | The kernel and the files needed to start the system. |
| `/dev` | Device files: each disk and terminal appears here as a file. |
| `/proc`, `/sys` | Files the kernel creates while the system runs, with information about processes and hardware. They are not on any disk. |
| `/mnt`, `/media` | Places where you attach other disks and USB sticks. |

## Look at a few of them

The file `/etc/hostname` holds the host name of the machine, the name it uses for itself:

```sh
cat /etc/hostname
```

```text
starport
```

The commands you type are files too. `ls` with two full paths shows that `ls` and `cp` live in `/usr/bin`:

```sh
ls /usr/bin/ls /usr/bin/cp
```

```text
/usr/bin/cp
/usr/bin/ls
```

Older systems kept commands in `/bin`. On Ubuntu 24.04, `/bin` is only a symbolic link, a file that points to another folder. `ls -ld` shows the folder itself instead of its contents (`-d`) in the long format (`-l`):

```sh
ls -ld /bin
```

```text
lrwxrwxrwx 1 root root 7 Apr 22  2024 /bin -> usr/bin
```

The `l` at the start and the arrow `->` show the link: `/bin` and `/usr/bin` are the same folder. The same is true for `/sbin` and `/lib`.

Now look at `/tmp`:

```sh
ls -ld /tmp
```

```text
drwxrwxrwt 1 root root 6 Dec  1 12:01 /tmp
```

The `d` at the start means directory. The letters after it show that every user may write here. The size and date on your playground are different.

Not every folder is open to you. The home folder of `root` is closed to other users:

```sh
ls /root
```

```text
ls: cannot open directory '/root': Permission denied
```

This is normal. `student` is not allowed to read the files of `root`. Every user has their own home folder, and the user `root` can read everything.

## Where to look for what

A few questions come up all the time. Settings of a service, such as the SSH server, are in a file or folder under `/etc`, here `/etc/ssh`. Log files are in `/var/log`; its list differs from machine to machine, because each service writes its own files. Your own work belongs in your home folder, and scratch files that may disappear belong in `/tmp`.

> [!TIP]
> **Why this matters for Cloud Native:** A container image has the same folders. Configuration files are mounted into `/etc/<app>`, applications are often installed in `/app` or `/opt`, and a container that writes to `/tmp` loses those files when it restarts. Kubernetes mounts a Secret or a ConfigMap into a folder of this tree, so knowing the layout tells you where to look.

You now know the jobs of the standard folders, and where to find settings, logs, programs and your own files on any Linux machine.

> [!NOTE]
> Fedora and RHEL follow the same standard. One visible difference is the main system log file: Ubuntu writes `/var/log/syslog`, RHEL writes `/var/log/messages`, and Fedora keeps these logs only in the systemd journal.

## Common pitfalls

> [!WARNING]
> - Do not keep your own files in `/tmp`. The system clears it at boot.
> - `/etc` holds settings, not programs. Programs are in `/usr/bin` and `/usr/sbin`.
> - `Permission denied` on `/root` or on some files in `/var/log` is not an error of the system. Ordinary users may not read them.
