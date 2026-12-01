# Find Files And Links

A server holds hundreds of thousands of files. You know a log file is called `thruster.log`, but not where it is; you type `kubectl` and want to know which program runs; you want `current.log` to always point at today's log. This module gives you the tools for all three.

## What you will learn

After this module, you can:

- search a folder tree by name, type, size and age with `find`;
- show which program a command runs with `which` and `type`;
- search the whole system quickly with `locate`, and refresh its database with `updatedb`;
- create, read and remove symbolic links with `ln -s`, `ls -l` and `readlink`, and recognise a broken link.

## How the module is laid out

**Search With find** walks a folder tree. **Find Programs And Indexed Files** covers `which`, `type` and `locate`. **Symbolic Links** creates and repairs links. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know absolute and relative paths, the standard folders, and how to create, move and remove files.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine with `plocate` installed. You are logged in as the user `student`. Your home folder holds a folder tree called `hangar` with files of different names, sizes and ages.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
