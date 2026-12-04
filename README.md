# The Original PC-Plus on a New Computer

With this folder, the authentic, original PC-Plus runs on a modern Windows, Mac, or Linux computer—just like on the old laptop, with all your accounting records intact. This is done using DOSBox-X, a free program that emulates an old DOS PC.

> **This repository is a starter kit, not a finished installation.** It contains only the launch scripts and DOSBox-X settings. It does **not** include PC-Plus or any accounting data. You clone it onto your own computer and then add your own copy of PC-Plus from your old machine (step 1 and 2 below).

## 1. Move PC-Plus from the Old Laptop (Do this soon!)

PC-Plus is normally located in the `C:\PCPLUS` folder on the old computer. The program is called `PCPLUS.COM`, and the accounting files are located in the same folder (or in subfolders).

1. **Insert a USB flash drive** into the old laptop.
2. **Copy the ENTIRE `C:\PCPLUS` folder** onto the USB drive.\
   *(Windows XP: Open "My Computer", right-click the `PCPLUS` folder, select "Copy", open the USB drive, right-click, and select "Paste".)*
3. **If the USB drive doesn't work on the old machine:** Use a floppy disk, PC-Plus's own backup function to `A:`, or a network cable.

> **Note:** Do not alter or delete the files on the old machine—keep them intact as an extra backup.

## 2. Prepare the New Computer

1. **Install DOSBox-X (free):** <https://dosbox-x.com>
2. **Clone this repository** to a path without spaces in the name, e.g. `C:\PCPLUS-DOS` (Windows) or `PCPLUS-DOS` in your Home folder (Mac/Linux):

   ```
   git clone https://github.com/Turmz/pc-plus-dosbox.git PCPLUS-DOS
   ```

   *(No Git? On the GitHub page, click **Code > Download ZIP**, unpack it and rename the folder to `PCPLUS-DOS`.)*
3. **Copy the `PCPLUS` folder** from the USB drive into the `C` subfolder here, so the file path looks like this:\
   `PCPLUS-DOS\C\PCPLUS\PCPLUS.COM`

## 3. Start the Program

* **Windows:** Double-click `Start PC-Plus (Windows).bat`
* **Mac:** Double-click `Start PC-Plus (Mac).command`\
  *(First time only: Right-click > Open, because it is not from the App Store)*
* **Linux:** Run `./start-pcplus-linux.sh`

**Fullscreen:** `Alt+Enter` (Mac: `Option+Enter` or `Video` > `Fullscreen`).

## Printing

When PC-Plus prints to the printer (`LPT1`), each page is saved as a PNG image in the `Udskrifter` (Printouts) folder, which can be opened and printed on any modern printer.\
*(If PC-Plus is set to a printer type other than Epson/IBM, select an Epson-compatible printer in PC-Plus's settings. On Windows, you can alternatively change `printoutput = png` to `printoutput = printer` in `dosbox-x.conf` to print directly or use "Microsoft Print to PDF".)*

## Backups

PC-Plus can only back up to floppy drive `A:`. Here, `A:` is mapped to the `DISKETTE` folder instead—meaning PC-Plus's built-in backup function works again, and the backups simply land in a regular folder.

However, the easiest backup of **everything** is simply to copy this entire folder (`PCPLUS-DOS`) to a USB drive or a cloud folder every now and then. The folder contains your financial records, so prefer an encrypted USB drive or cloud service.

> **Never push your own copy back to GitHub.** Your PC-Plus program, accounting files, backups and printouts live in `C`, `DISKETTE` and `Udskrifter`. `.gitignore` keeps these out of Git, but `git add -f`, a changed `.gitignore` or data saved in other folders can still get them committed. If you use Git with your copy at all, check `git status` before every commit.

## Troubleshooting

* **"DOSBox-X er ikke installeret" (DOSBox-X is not installed):** Install it from <https://dosbox-x.com> (use the default installation folder on Windows).
* **Weird characters instead of æ, ø, å:** Check that the lines `country = 45,865` and `keyboardlayout = dk` are present in `dosbox-x.conf`.
* **The program is named something other than `PCPLUS.COM`:** Change the last `PCPLUS` in the startup file to match the actual filename.