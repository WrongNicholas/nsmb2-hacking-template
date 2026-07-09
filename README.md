# NSMB2 Hacking Template for macOS
This template automates the setup for New Super Mario Bros. 2 ROM hacking on macOS.

# Prerequisites
This repository does not include a copy of New Super Mario Bros. 2.
You must provide your own CIA file and place it in the root directory of this project with the following name:
`nsmb2.cia`
For help dumping a CIA from your own game, see the [NSMBHD CIA dumping and extraction guide](https://nsmbhd.net/thread/4635-how-to-dump-and-extract-cia-files-tutorial/).

# Setup
From the project root, make `ctrtool` executable:
```sh
chmod +x ctrtool
```
Then extract the game files:
```sh
make dump
```
This will create:
```sh
nsmb2.cxi
exheader.bin
romfs/
exefs/
```
