# SlimeOS Desktop

Repository: https://github.com/nemudry1337/SlimeOS-Desktop

Version **Release 2.0 Desktop** · 2026-12-30 · build 78

## Desktop Edition
- The whole system is stored on the computer's own drive (`/SlimeOS.lua` and `/System Folder/`). No floppy disk is required.
- SlimeOS Desktop can only start from the computer's drive; booting from a floppy disk is not supported.
- `/startup.lua` launches `/SlimeOS.lua` directly. The old floppy boot loader (`SlimeOS_Boot.lua`) is not created.
- Installing or updating over an older Floppy Edition removes the old `SlimeOS_Boot.lua` (kept as a backup) and switches `startup.lua` to `/SlimeOS.lua`.
- System Update always installs onto the computer's own drive.

## What's New in Release 2.0
- **Mac OS 9.0 Platinum UI**: redesigned windows, active/inactive title bars, drop shadows, top menu bar, Start/Slime menu, selection highlights, and desktop icon outlines.
- **Boot Screen & Startup Chime**: colored SlimeOS 2.0 splash screen with a square Minecraft Slime logo, progress bar, extension badges, and Mac OS 9.0 startup chord.
- **Slime Paint 2.0**: full 16-color palette (FG/BG), colored readable tools, and 1-page scaled printing via `Imagewriter`.
- **Minecraft Clock**: rotating Minecraft-style Day/Night dial with Sun/Moon/twilight sky, digital readout, and 12H/24H toggle.
- **Devices & Calculator**: redesigned Platinum interfaces with pixel-art driver icons in Devices and color-coded keys + keyboard input in Calculator.
- **Control Panel & Wallpapers**: 8 procedural wallpapers (`Hills`, `Night City`, `Slime`, `Solid color`, `Ocean`, `Sunset`, `Forest`, `Matrix`).
- **Performance & VFS**: O(1) `blit` color lookup, zero-allocation window canvas, faster boot & kernel loop, and precomputed VFS protection checks.
- **Standalone Games**: `Snake.lua` (with chiptune music, SFX, turn queue, and custom icon), `Frogger.lua`, and `Tetris.lua` for separate floppy disks.

## Installation & Updates
- Desktop installer (no floppy disk needed): run `SlimeOS_Desktop_Installer.lua` in CC:Tweaked. It installs the complete SlimeOS Desktop system onto the computer's own drive and preserves existing startup files as backups.
- The `update/` directory contains the files used by the built-in SlimeOS updater. Keep the directory structure and file bytes unchanged.
- To update from the terminal inside SlimeOS, open the Slime menu and choose **System Update...**, or run `/System Folder/System Update`.
- Requires a color computer or color terminal. Monochrome mode is no longer available.
