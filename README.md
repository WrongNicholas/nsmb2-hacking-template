# NSMB2 Hacking Template for macOS
This template automates the extraction and rebuilding process for *New Super Mario Bros. 2* ROM hacking on macOS.

It does not replace or reimplement the underlying Nintendo 3DS tooling. It is simply a Makefile-based automation layer for working with `ctrtool`, `makerom`, and `3dstool` through a small set of consistent commands.

# Prerequisites
This repository does not include a copy of *New Super Mario Bros. 2*. You must provide a legally obtained copy of the game yourself.

Place your CIA file in the root directory of the project using the following filename:
```
nsmb2.cia
```

For help dumping a CIA from your own game, see the [3DS Hacks Guide: Dumping a Game Cartridge](https://3ds.hacks.guide/dumping-titles-and-game-cartridges.html#dumping-a-game-cartridge).

# Required Tools
This repository does not redistribute the tools used to extract and rebuild Nintendo 3DS files. You must download them separately from their original projects.

Download the macOS releases of `ctrtool` and `makerom` from:
- [makerom_015_ctrtool v0.15](https://github.com/profi200/Project_CTR/releases/download/0.15/makerom_015_ctrtool.zip)

Download the macOS release of `3dstool` from:
- [3dstool v1.2.6](https://github.com/dnasdw/3dstool/releases/download/v1.2.6/3dstool_macos_x86_64.tar.gz)

Extract the downloaded archives and place the following files in the root directory of this project:
```text
ctrtool
makerom
3dstool
ext_key.txt
ignore_3dstool.txt
```

The `ext_key.txt` and `ignore_3dstool.txt` files are included with `3dstool`.
Keep them alongside the `3dstool` executable.

Your project directory should look like this:
```text
.
├── Makefile
├── README.md
├── nsmb2.cia
├── ctrtool
├── makerom
├── 3dstool
├── ext_key.txt
└── ignore_3dstool.txt
```

You will also need `make`, which is available through the macOS Command Line Tools:
```sh
xcode-select --install
```

# Allowing the Tools to Run on macOS
Because `ctrtool`, `3dstool`, and `makerom` are unsigned command-line tools downloaded from the internet, macOS may block them the first time they are opened.

Before running any Makefile commands, make the tools executable:
```sh
chmod +x ctrtool 3dstool makerom
```
Then try running each tool individually:
```sh
./ctrtool
./3dstool
./makerom
```

macOS may display a warning saying that one or more of the tools could not be opened or could not be verified.

After attempting to run a blocked tool, open **System Settings -> Privacy & Security**.

Scroll down to the Security section and select **Open Anyway** for the blocked tool.
Confirm that you want to open it, then run the tool again from the terminal.

You may need to repeat this process separately for `ctrtool`, `3dstool`, and `makerom`.

Once all three tools can be run individually, you can proceed. Only approve binaries downloaded from the official Project_CTR and 3dstool release pages.

# Workflow
Extract the original game files:
```sh
make dump
```

This creates the following files and directories:
```text
romfs/
exefs/
exheader.bin
nsmb2.cxi
```

Edit the extracted game files using [CoinKiller](https://github.com/ExplosBlue/CoinKiller) or another compatible tool.

When you are ready, rebuild the modified game:
```sh
make rebuild
```
The finished CIA will be created in the project root:
```text
nsmb2-modified.cia
```

# Additional Commands
Run the following command to view the complete list of available `make` commands:
```sh
make help
```

The individual RomFS, ExeFS, CXI, and cleanup commands are mainly intended for troubleshooting. In most cases, you should only need `dump` and `rebuild`.

# Credits
This project would not be possible without the following tools:
- `ctrtool`
- `makerom`
- `3dstool`

This repository does not claim ownership of these tools. It simply automates their command-line workflows to make NSMB2 ROM hacking more convenient on macOS.
