# Archive, Back Up And Clean An Inbox Folder

The workspace `~/files-149-010-02-01` holds the folder `inbox` with three flight logs, a crew roster and two temporary files.

1. Move the three files `flight-log-2026-11-*.txt` from `inbox` into a new folder `archive/2026-11` in the workspace.
2. Copy `inbox/crew-roster.txt` into a new folder `backup` in the workspace. The original stays in `inbox`.
3. Remove every `.tmp` file from `inbox`.

You are done when `astrona submit --watch` shows every check passing. Do not change the text of any file, and do not remove `inbox`.
