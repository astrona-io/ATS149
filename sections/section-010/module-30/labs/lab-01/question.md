# Change A Settings File In A Terminal Editor

The workspace `~/edit-149-010-03-01` holds the settings file `station.conf`. Use `nano` or `vim`.

1. In `station.conf`, change the line `mode=standby` to `mode=active`.
2. In `station.conf`, remove the line `debug=true`.
3. Create the file `crew-note.txt` in the workspace with the single line `Docking at 14:00`.

You are done when `astrona submit --watch` shows every check passing. Keep the other lines of `station.conf` as they are.
