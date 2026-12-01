# Summary

`find` walks a folder tree and reads the disk on every search. The starting folder comes first, then the tests:

- `-name "*.log"` and `-iname` match the last part of the path; quote the pattern.
- `-type f`, `-type d` and `-type l` keep files, folders and links.
- `-size +1M` keeps files bigger than 1 MiB; `-mtime +7` keeps files changed more than seven days ago.
- `2>/dev/null` hides the `Permission denied` messages of a search from `/`.

`which` prints the program that a command runs, found through `PATH`; `type` also knows builtins and aliases. `locate` searches a database of file names and answers at once, but only knows files that existed at the last `sudo updatedb`.

A symbolic link is a small file that holds a path to its target. `ln -s target name` creates it, `ls -l` shows `name -> target`, `readlink -f` prints the full target, and `ln -sf` changes it. A relative target is read from the folder of the link. When the target moves, the link breaks; `find -xtype l` lists broken links. `rm name` removes only the link.

<!-- astrona:playground:destroy -->
