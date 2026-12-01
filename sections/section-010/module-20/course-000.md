# Working With Files

Most work on a Linux server is work with files: you create a folder for a project, copy a configuration file before you change it, move old logs into an archive and remove what is no longer needed. Linux does all of this with a handful of short commands.

This module teaches those commands, and the wildcards that let one command work on many files at once.

## What you will learn

After this module, you can:

- create folders with `mkdir` and `mkdir -p`, and empty files with `touch`;
- read the long listing of `ls -l` and print a file with `cat`;
- copy with `cp` and `cp -r`, and move or rename with `mv`;
- remove files and folders with `rm`, `rmdir` and `rm -r`, and know that there is no undo;
- select many files at once with the wildcards `*` and `?`.

## How the module is laid out

**Create And List Files** builds a small folder tree. **Copy, Move And Remove** changes it and cleans it up again. **Wildcards** works on a group of files with one command. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know the filesystem tree, absolute and relative paths, and how to move around with `cd` and `pwd`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`. Your home folder holds a folder called `cargo` with a few practice files for the wildcards part.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
