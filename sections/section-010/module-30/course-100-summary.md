# Summary

A terminal text editor changes files on machines that have no desktop.

`nano` is always ready for typing and lists its shortcuts at the bottom; `^` means Ctrl and `M-` means Alt.

- Ctrl+O saves, and Enter confirms the file name.
- Ctrl+X leaves, and asks first when there are unsaved changes.
- Alt+U undoes the last change.

`vim` is a modal editor. It starts in normal mode, where keys are commands.

- `i` switches to insert mode for typing; Esc goes back to normal mode.
- `dd` deletes a line, `x` deletes a character, `u` undoes and `/text` searches.
- `:wq` saves and quits, `:q` quits when nothing changed and `:q!` quits and throws the changes away.

Copy a file before you edit it, and open files in `/etc` with `sudo`.

<!-- astrona:playground:destroy -->
