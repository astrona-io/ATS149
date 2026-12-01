# Summary

Linux keeps every file in one tree of folders. The top of the tree is the root folder `/`, and there are no drive letters. A path names a file or folder by the folders that lead to it, separated by `/`.

An absolute path starts with `/` and means the same place from anywhere. A relative path starts from the current working directory, which `pwd` prints and `cd` changes. In a relative path, `.` is the current folder and `..` is the parent folder. `~` is your home folder, `cd` alone takes you there and `cd -` takes you back to the folder before.

The standard folders have fixed jobs, written down in the Filesystem Hierarchy Standard. These are the ones you use most:

- `/etc`: system-wide configuration files.
- `/home`: the home folders of the users; `/root` is the home folder of `root`.
- `/var/log`: log files.
- `/tmp`: temporary files, cleared at boot.
- `/usr/bin` and `/usr/sbin`: the commands; `/bin` and `/sbin` are links to them.

<!-- astrona:playground:destroy -->
