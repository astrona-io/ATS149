# Edit With nano

`nano` shows the keys you need at the bottom of the screen, so you can use it on your first day. This part changes one line of a settings file with it.

Start `bash` first if your prompt is only `$`, then go to the practice folder:

```sh
cd ~/drills
cat station.conf
```

```text
name=starport
port=8080
mode=standby
```

## Open the file

Make a copy first, so you can always go back:

```sh
cp station.conf station.conf.bak
```

Open the file:

```sh
nano station.conf
```

`nano` fills the terminal:

```text
  GNU nano 7.2                      station.conf
name=starport
port=8080
mode=standby



                                [ Read 3 lines ]
^G Help      ^O Write Out ^W Where Is  ^K Cut       ^T Execute   ^C Location
^X Exit      ^R Read File ^\ Replace   ^U Paste     ^J Justify   ^/ Go To Line
```

The two lines at the bottom list the shortcuts. `^` means the Ctrl key: `^X` is Ctrl+X. `M-` means the Alt key.

## Change a line

`nano` is always ready for typing. Move the cursor with the arrow keys to the end of `mode=standby`, delete `standby` with Backspace and type `active`. The `*` after the file name in the top line shows that the file has changes that are not saved yet:

```text
  GNU nano 7.2                      station.conf *
name=starport
port=8080
mode=active
```

Made a mistake? Alt+U undoes the last change.

## Save and exit

Ctrl+O (write out) saves. `nano` asks for the file name and offers the current one:

```text
File Name to Write: station.conf
```

Press Enter to keep it. `nano` confirms:

```text
                               [ Wrote 3 lines ]
```

Ctrl+X leaves `nano`. If there are changes that are not saved, it asks first:

```text
Save modified buffer?
 Y Yes
 N No           ^C Cancel
```

`Y` saves (then Enter for the file name), `N` throws the changes away, and Ctrl+C goes back to the file. Check the result in the shell:

```sh
cat station.conf
```

```text
name=starport
port=8080
mode=active
```

## Undo

Put the original file back from the copy, and remove the copy:

```sh
mv station.conf.bak station.conf
```

`mv` replaces the edited `station.conf` with the backup, so the backup name is gone too.

> [!TIP]
> **Why this matters for Cloud Native:** Many container images and Kubernetes nodes have a small editor. When you change `/etc/containerd/config.toml` on a node or a manifest on a jump host, you do it in a terminal editor, often with `sudo nano`. `kubectl edit` opens a resource in the editor named in the variable `KUBE_EDITOR` or `EDITOR`, so `EDITOR=nano kubectl edit ...` gives you `nano`.

You can now open a file in `nano`, change it, save it with Ctrl+O, leave with Ctrl+X and undo with Alt+U.

> [!NOTE]
> Fedora installs `nano` and makes it the default editor. On RHEL, install it with `sudo dnf install nano`.

## Common pitfalls

> [!WARNING]
> - Ctrl+S, Ctrl+C and Ctrl+V do not save, copy and paste as in desktop programs. Use the shortcuts at the bottom of the screen.
> - A file in `/etc` belongs to `root`. Open it with `sudo nano`, or `nano` cannot save it and reports `Permission denied`.
> - Answering `N` to `Save modified buffer?` throws every change away.
