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

You will also need `make`, which is available through the macOS Command Line Tools:
```sh
xcode-select --install
```

Before using the template for the first time, make the included tools executable:
```sh
chmod +x ctrtool 3dstool makerom
```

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

This repository does not claim ownership of these tools. Its purpose is only to provide a simpler macOS-oriented workflow that automates and streamlines interacting with them.
