# Edit Files With nano And vim

On a server there is no mouse and often no graphical desktop. When a setting in `/etc` must change, you open the file in a text editor that runs inside the terminal. Ubuntu ships two of them: `nano`, which is easy to learn, and `vim`, which is on almost every Linux machine and inside many container images.

This module teaches enough of both to open a file, change it, save it and leave without harm.

## What you will learn

After this module, you can:

- open, change, save and close a file in `nano`;
- explain the normal mode and the insert mode of `vim`;
- insert text, delete a line and undo a change in `vim`;
- save and quit `vim` with `:wq`, and quit without saving with `:q!`.

## How the module is laid out

**Edit With nano** walks through one change in `nano`. **Edit With vim** makes changes in `vim` and shows how to leave it. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to create, copy and print files with `touch`, `cp` and `cat`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine with `nano` and `vim` installed. You are logged in as the user `student`. Your home folder holds the folder `drills` with a small settings file called `station.conf`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
