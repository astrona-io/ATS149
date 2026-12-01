# The Filesystem Layout

On Windows, files live on drives such as `C:` and `D:`. Linux has no drive letters. It keeps every file in one tree of folders, and every server, container and Kubernetes node uses the same layout. Once you know it, you know where to look for settings, logs and programs on any Linux machine.

This module shows how the tree is built, how to name a file with a path, and what the standard folders are for.

## What you will learn

After this module, you can:

- explain what the root folder `/` and the filesystem tree are;
- tell an absolute path from a relative path, and use `.`, `..` and `~`;
- show your current folder with `pwd` and change it with `cd`;
- name the job of the standard folders, such as `/etc`, `/home`, `/var/log`, `/tmp` and `/usr/bin`.

## How the module is laid out

**The Filesystem Tree** explains the tree, paths and how to move through them. **The Standard Folders** walks through the folders every Linux system has. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to type a command with options and arguments, and how to start `bash` when the terminal opens in `sh`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`. Your home folder holds a small tree of practice folders called `station`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
