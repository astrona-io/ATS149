# Find A File, A Program And Link The Newest Log

The workspace is `~/links-149-010-04-01`. The folder `/srv/archive` holds an old archive tree, with station logs in `/srv/archive/logs`.

1. A file called `docking-codes.txt` is somewhere below `/srv/archive`. Save its absolute path to `docking-path.txt`.
2. Save the absolute path of the program that runs when you type `nano` to `nano-path.txt`.
3. Create a symbolic link `current-log` in the workspace that points to the newest log file in `/srv/archive/logs`. The date is part of each file name.

Each answer file holds only the path, and all files go in `~/links-149-010-04-01`. You are done when `astrona submit --watch` shows every check passing. Do not change `/srv/archive`.
