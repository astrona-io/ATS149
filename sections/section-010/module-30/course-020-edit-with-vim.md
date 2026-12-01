# Edit With vim

`vim` (Vi IMproved) is on nearly every Linux system, and its older form `vi` is on almost all of them. Sooner or later a machine opens a file in `vim` for you, for example through `kubectl edit` or `git commit`. This part teaches the few keys you need to make a change and get out again.

Work in the practice folder:

```sh
cd ~/drills
```

## Modes

`vim` is a modal editor: what a key does depends on the mode you are in.

- Normal mode is where `vim` starts. Keys are commands: `j` moves down, `dd` deletes a line. You do not type text here.
- Insert mode is for typing text. `i` switches from normal mode to insert mode. Esc goes back to normal mode.
- Command-line mode starts when you type `:` in normal mode. You type a command such as `:wq` at the bottom and press Enter.

When you are lost, press Esc. It always brings you back to normal mode.

![Diagram: vim modes. Normal mode in the middle, i to insert mode and Esc back, colon to command-line mode and Enter or Esc back](images/vim-modes.svg)

## Open the file

```sh
vim station.conf
```

```text
name=starport
port=8080
mode=standby
~
~
~
~
"station.conf" 3L, 37B                    1,1           All
```

The `~` lines are past the end of the file. The bottom line shows the file name, 3 lines and 37 bytes, and the cursor position: line 1, column 1.

## Insert a line

Press `j` once to move to line 2, then `i` to switch to insert mode. The bottom line says so:

```text
-- INSERT --                              2,1           All
```

Type `listen=0.0.0.0` and press Enter. The text goes in before the cursor:

```text
name=starport
listen=0.0.0.0
port=8080
mode=standby
```

## Save and quit

Press Esc to go back to normal mode. Type `:wq` (write and quit). It appears at the bottom:

```text
:wq
```

Press Enter. `vim` saves and closes, and you are back in the shell:

```sh
cat station.conf
```

```text
name=starport
listen=0.0.0.0
port=8080
mode=standby
```

## Delete a line and undo

Open the file again with `vim station.conf`. In normal mode, `G` moves to the last line and `dd` deletes the line under the cursor. Press `G`, then `dd`. `mode=standby` is gone:

```text
name=starport
listen=0.0.0.0
port=8080
~
```

`u` undoes the last change. Press `u` and the line comes back:

```text
1 more line; before #1  1 second ago                          4,1           All
```

Two more normal-mode keys are worth knowing: `x` deletes the character under the cursor, and `/port` followed by Enter jumps to the next `port` in the file.

## Quit without saving

Press `dd` again to make a change you do not want, and try to quit with `:q` and Enter. `vim` refuses, because the change is not saved:

```text
E37: No write since last change (add ! to override)
```

`:q!` quits and throws every change away. Type it and press Enter. The file keeps its last saved text:

```sh
cat station.conf
```

```text
name=starport
listen=0.0.0.0
port=8080
mode=standby
```

## Undo

Remove the line you added, so the file is as it was at the start. `sed -i '/^listen=/d'` deletes every line that starts with `listen=` in place, without an editor:

```sh
sed -i '/^listen=/d' station.conf
cat station.conf
```

```text
name=starport
port=8080
mode=standby
```

You can do the same in `vim`: move to the line, `dd`, then `:wq`.

> [!TIP]
> **Why this matters for Cloud Native:** `kubectl edit` opens a live Kubernetes resource in `vi` unless `KUBE_EDITOR` or `EDITOR` says otherwise. Many minimal container images ship `vi` and nothing else. Knowing `i`, Esc, `:wq` and `:q!` means you can always make a change and always get out.

You can now switch between the modes of `vim`, insert text, delete a line with `dd`, undo with `u`, save with `:wq` and quit without saving with `:q!`.

> [!NOTE]
> Fedora and RHEL install a small `vi` by default, which uses the same keys. Install the full editor with `sudo dnf install vim-enhanced`. On both Ubuntu and Fedora, `vimtutor` starts a 30-minute practice lesson.

## Common pitfalls

> [!WARNING]
> - Typing in normal mode runs commands instead of adding text. Press Esc, then `i`, then type.
> - `:wq` typed in insert mode becomes text in the file. Press Esc first.
> - `:q` refuses to quit with unsaved changes. Use `:wq` to keep them or `:q!` to throw them away.
