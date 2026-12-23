# 3D Maker 0.1.0

**Early version, still being fixed. Expect bugs, and keep copies of anything you care about.** Made 23 December 2026.

3D Maker turns pictures or words into 3D models for games and 3D printing, and makes pixel art characters and objects.
Everything runs on your own PC. Your pictures are not sent anywhere.

## What you need

| | With the 3D AI | Without the 3D AI |
|---|---|---|
| Linux | 64-bit Intel or AMD PC. Made on Zorin OS 18 (Ubuntu 24.04). Others are not tried yet | the same |
| Graphics card | Nvidia, GTX 16 / RTX 20 or newer, driver 580 or newer. Made on a 16 GB card. 8 to 12 GB may work, nobody has tried | any |
| Normal memory | 32 GB is what it was made on. Less than 12 GB is too little | any |
| Free disk space | about 50 GB | about 1 GB |
| Download | about 39 GB | about 80 MB |

More normal memory does not replace a graphics card, and AMD or Intel graphics do not work for the AI.

**Without the 3D AI** you can use the library, the 3D viewer, saving and stands for models you already have, drawing pixel
art by hand, and maps. You cannot make or change anything with AI. The AI buttons are still shown there, and pressing one
only gives a message that it did not work.

## Install

Open a terminal, paste this line and press Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash
```

It checks your PC, shows what it will download and asks before it starts. You can stop with Ctrl+C and paste the line again
later: it goes on where it stopped. If system parts are missing, it shows the exact command for them. It never asks for your
password itself.

- Only look if your PC is good enough: `curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash -s -- --check`
- No suitable graphics card: `curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash -s -- --no-ai`
- Update: paste the first line again. Remove: `curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash -s -- --uninstall`

After that, 3D Maker is in your apps menu.

## Where things go

Everything is in your own home folder, under `~/.local/share/`:

- `3d-maker-app`: the app
- `image-to-3d`: the AI program, its files and its own Python
- `3d-maker`: **what you make**
- a menu entry and an icon in `applications` and `icons`

The 3D AI never uses more than 14 GB of normal memory, and is stopped if your PC runs low.

## Update

Paste the install line again. The big files stay, so it is quick. What you made stays too.

## Remove

    curl -fsSL https://raw.githubusercontent.com/Deaboro/3d-maker/main/get.sh | bash -s -- --uninstall

This removes the app, the AI files and the program parts. **What you made stays** in `~/.local/share/3d-maker`.
Adding ` --keep-ai` also leaves the big AI files, for installing again later.

## If something goes wrong

- *The app doesn't open:* run `~/.local/share/3d-maker-app/maker3d` in a terminal and read the last lines.
- *Making something fails:* close games and big programs, and pick "Quick" shape detail. The AI's own messages are in
  `~/.local/share/image-to-3d/server.log`.
- *A download keeps stopping:* paste the install line again. With ` -s -- --verify` after it, it checks every AI file again.

## Rules for using and passing it on

See `LICENCES.md`. In short: some of the AI files are not free for every use, so read it before you sell anything you made.
