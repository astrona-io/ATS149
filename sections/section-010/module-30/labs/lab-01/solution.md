# Change A Settings File In A Terminal Editor — Solution

You solve this lab with `nano` and `vim`. Either editor can do every task; this solution uses both. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and print the file:

```sh
bash
cd ~/edit-149-010-03-01
cat station.conf
```

```text
name=starport
port=8080
mode=standby
debug=true
```

## Step 2: change the mode with nano (check `mode-active`)

```sh
nano station.conf
```

Move the cursor with the arrow keys to the end of `mode=standby`. Delete `standby` with Backspace and type `active`. Save with Ctrl+O, press Enter to keep the name, and leave with Ctrl+X.

## Step 3: remove the debug line with vim (check `debug-removed`)

```sh
vim station.conf
```

`vim` starts in normal mode. Type `/debug` and press Enter to jump to the line. Press `dd` to delete it. The file now shows:

```text
name=starport
port=8080
mode=active
```

Type `:wq` and press Enter to save and quit. Check the file:

```sh
cat station.conf
```

```text
name=starport
port=8080
mode=active
```

## Step 4: write the crew note (check `crew-note`)

`nano` creates a file that does not exist yet:

```sh
nano crew-note.txt
```

The status line shows `[ New File ]`. Type `Docking at 14:00`, save with Ctrl+O and Enter, and leave with Ctrl+X.

```sh
cat crew-note.txt
```

```text
Docking at 14:00
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To undo the changes on your own machine, open `station.conf` again, set `mode=standby`, add the line `debug=true`, and remove the note with `rm crew-note.txt`.

## Common pitfalls

> [!WARNING]
> - In `vim`, `:wq` typed in insert mode becomes text in the file. Press Esc first.
> - Leaving `nano` and answering `N` to `Save modified buffer?` throws the change away. Run `cat station.conf` to check.
> - `crew-note.txt` must hold only `Docking at 14:00`. Extra words or a different time keep the check red.
