GALAXY ON FIRE (NATIVE REMAKE) - PORTMASTER PORT  v0.1.0  (ALL DEVICES)
=======================================================================
One package for all 64-bit PortMaster handhelds. Confirmed on the Anbernic
RG34XX SP (Stock OS MOD). Other devices: see DEVICES.txt.

This package contains the launchers and the engine (gof1.arm64, v1.2.0).
It contains NO game. You need your own Galaxy on Fire 1 iPhone IPA.


WHAT YOU NEED
-------------
1. A handheld with PortMaster working. Open PortMaster once with Wi-Fi ON
   so it can download the Weston runtime (weston_pkg_0.2).
2. Your own Galaxy on Fire 1 iPhone IPA. Version 1.1.5 is the tested one.
   It must be decrypted. Java phone (.jar) versions do NOT work.


STEP 1 - COPY TO THE SD CARD
----------------------------
Put the SD card in your PC. Open the folder where your other ports are
(other .sh files are there): Roms/PORTS on Anbernic Stock OS MOD,
ROMS/ports on muOS, roms/ports on Knulli/ROCKNIX. Copy these three things into it:

   GalaxyOnFire.sh
   GalaxyOnFire-MenuMode.sh
   galaxyonfire          (the whole folder)


STEP 2 - ADD YOUR IPA
---------------------
Copy your .ipa into   galaxyonfire/ipa/
Any name is fine (the launcher removes spaces from it by itself).
Only ONE .ipa in that folder.


STEP 3 - FIRST START (IMPORT)
-----------------------------
Put the card back, refresh the game list, open  GalaxyOnFire-MenuMode.
The game imports your IPA. This takes several minutes. The screen may
look frozen. DO NOT POWER OFF. Wait for the title menu.

While you're in Menu Mode, set Options -> Display -> Frame rate limit: 30
for smoother play. Quit with Select+Start.


STEP 4 - PLAY
-------------
Open  GalaxyOnFire.

   D-pad ............... Steer / move in menus
   A ................... Fire / select
   B ................... Pause / back
   X ................... Next weapon
   Y ................... Dock (near a station)
   L1 / R1 ............. Slower / faster
   L2 .................. Missiles
   R2 .................. Boost
   Start ............... Confirm / dismiss radio message
   Select .............. Autopilot
   Menu/Function ....... Time acceleration (if your device has it)
   L3 / R3 ............. Camera / quick save   (stick devices only)
   Left stick .......... Strafe + throttle     (stick devices only)
   Right stick ......... Steer                 (stick devices only)
   Select + Start ...... Quit

NO L2/R2 ON YOUR DEVICE? (RG35XX SP, RG SP, RG28XX H, ...)
The launcher notices and changes the layout by itself:
   Select = Missiles, Menu/Function = Boost.
   Autopilot and Time acceleration are not available.

Own layout: copy galaxyonfire/gof_keys.gptk to gof_keys_custom.gptk in the
same folder and edit it. That file is then always used.

Devices with two real analog sticks can let the game read the controller
itself: open galaxyonfire/profile.txt and change the first line to  pad .
Note: PortMaster reports "2 sticks" even on some devices that have none
(like the RG34XX SP), so "auto" is not used by default.


IMPORT AGAIN / CHANGE IPA
-------------------------
The IPA is only imported once. To import again, delete the hidden file
galaxyonfire/ipa/.imported  (or delete the ipa folder, make a new empty
one called ipa, and put the .ipa back).


IMPORT ON A PC (if a 1 GB device crashes during import)
-------------------------------------------------------
Untested route:
1. On your PC download the Windows zip of the SAME engine version (1.2.0)
   from https://github.com/TheWWWorm/galaxian/releases, run gof1.exe and
   import your IPA there (Choose game IPA...). Close the game.
2. Open  %APPDATA%\gof1-remake  (Win+R, paste, Enter). On Linux:
   ~/.local/share/gof1-remake
3. Copy that whole gof1-remake folder to the card into  galaxyonfire/conf/
   so you get  galaxyonfire/conf/gof1-remake/
4. In galaxyonfire/ipa/ create an empty file named  .imported
   (or remove the .ipa) so the handheld doesn't import again.
If the game still asks for the IPA, please report it.


IF IT DOESN'T WORK
------------------
Open  galaxyonfire/log.txt  on your PC first.

 "Engine missing" .......... galaxyonfire/gof1.arm64 is missing. Copy the
                             whole galaxyonfire folder again.
 "selected file could not be opened"
                             Delete ipa/.imported and start Menu Mode again.
                             Make sure the file ends in .ipa.
 Black screen / EGL error .. Edit galaxyonfire/weston_mode.txt, replace the
                             first line with the next mode listed in it.
 Weston / runtime error .... Wi-Fi on, open PortMaster, let it update.
 Buttons do things twice ... Send log.txt (see the "Hiding gamepad" line).
 Menus scroll too fast ..... Use GalaxyOnFire-MenuMode for menus.
 Slow / stutter ............ Options -> Display -> Frame rate limit 30.

Report problems: https://github.com/ROARPTHEGREAT/galaxyonfire-portmaster/issues
Attach log.txt. NEVER attach your IPA or the conf folder.


BACKUPS
-------
Saves and the imported game data are in  galaxyonfire/conf/gof1-remake/ .
Copy galaxyonfire/conf/ to your PC now and then. Don't share it: it
contains game content from your IPA.


CREDITS
-------
Port: ROARPTHEGREAT - https://github.com/ROARPTHEGREAT
Engine: TheWWWorm - https://github.com/TheWWWorm
        (game engine repo: https://github.com/TheWWWorm/galaxian)
Original game: Fishlabs. Not an official Fishlabs release.
Thanks: PortMaster team, binarycounter (Westonpack), cbepx-me and kai4man
(Anbernic Stock OS MOD + PortMaster), muOS community. See CREDITS.txt.
