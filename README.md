<div align="center">

<img src="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/branding/icon.png" alt="Galaxy on Fire icon" width="128" height="128">

# Galaxy on Fire

**TheWWWorm's native remake of the space classic, on your handheld**

A [PortMaster](https://portmaster.games) port by [ROARPTHEGREAT](https://github.com/ROARPTHEGREAT)

[![Latest release](https://img.shields.io/github/v/release/ROARPTHEGREAT/galaxyonfire-portmaster?style=flat-square&label=release&color=2ea44f)](https://github.com/ROARPTHEGREAT/galaxyonfire-portmaster/releases/latest) [![Downloads](https://img.shields.io/github/downloads/ROARPTHEGREAT/galaxyonfire-portmaster/total?style=flat-square&color=1f6feb)](https://github.com/ROARPTHEGREAT/galaxyonfire-portmaster/releases) ![Tested on RG34XXSP](https://img.shields.io/badge/tested_on-RG34XXSP-8957e5?style=flat-square) [![License: MIT](https://img.shields.io/badge/license-MIT-6e7681?style=flat-square)](LICENSE)

[**Download**](https://github.com/ROARPTHEGREAT/galaxyonfire-portmaster/releases/latest) &nbsp;·&nbsp; [**Install**](#install) &nbsp;·&nbsp; [**Wiki guide**](https://github.com/ROARPTHEGREAT/ROARPTHEGREAT/wiki/Galaxy-on-Fire) &nbsp;·&nbsp; [**Report a problem**](https://github.com/ROARPTHEGREAT/galaxyonfire-portmaster/issues) &nbsp;·&nbsp; [**More ports**](#more-ports)

</div>

## Screenshots

<table>
  <tr>
    <td width="50%"><a href="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/screenshots/asteroid-field-station.jpg"><img src="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/screenshots/asteroid-field-station.jpg" alt="Galaxy on Fire screenshot 1" width="100%"></a></td>
    <td width="50%"><a href="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/screenshots/wingmen-desert-planet.jpg"><img src="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/screenshots/wingmen-desert-planet.jpg" alt="Galaxy on Fire screenshot 2" width="100%"></a></td>
  </tr>
  <tr>
    <td width="50%"><a href="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/screenshots/void-cruiser.jpg"><img src="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/screenshots/void-cruiser.jpg" alt="Galaxy on Fire screenshot 3" width="100%"></a></td>
  </tr>
</table>

<sub>Screenshots and icon come from the [Galaxy on Fire remake](https://github.com/TheWWWorm/galaxian) by TheWWWorm and belong to their owners.</sub>

## About

A PortMaster port of [TheWWWorm](https://github.com/TheWWWorm)'s [Galaxy on Fire 1 native remake](https://github.com/TheWWWorm/galaxian) for 64-bit Linux handhelds. **One zip for all devices**: the launcher adapts to the screen, buttons and chip it finds.

Port by **[ROARPTHEGREAT](https://github.com/ROARPTHEGREAT)**.

> [!IMPORTANT]
> **Bring your own game.** This port includes the launchers and the remake engine. It contains no Galaxy on Fire content. You need your own decrypted Galaxy on Fire 1 iPhone IPA (1.1.5 is the tested version).

| Status | **Runs on RG34XX SP** (Stock OS MOD v3.9.8+ with PortMaster) |
|---|---|
| Likely | Anbernic H700 family: RG28XX H, RG34XX H, RG35XX 2024/H/PLUS/PRO/SP, RG40XX H/V, RGCUBEXX, RG SP |
| Might work, slower | BatleXP G350, GKD Pixel 2 (RK3326) |
| Uncertain | RG Vita Pro, TrimUI Brick / Brick Pro / Smart Pro |
| Details | [DEVICES.txt](port/DEVICES.txt). Testers wanted! |
| Engine | `gof1.arm64` v1.2.0, Godot 4.7 (GL Compatibility) |
| Runtime | Westonpack `weston_pkg_0.2` (PortMaster downloads it) |

## Download

Get **`GalaxyOnFire-PortMaster-AllDevices-v0.1.0.zip`** from [Releases](../../releases). Don't use GitHub's green *Code* button: that copy doesn't include the engine.

## Install

1. Turn on Wi-Fi and open PortMaster once, so it can download the Weston runtime.
2. Unzip the release on your PC. Copy `GalaxyOnFire.sh`, `GalaxyOnFire-MenuMode.sh` and the `galaxyonfire` folder into your ports folder: `Roms/PORTS` on Anbernic Stock OS MOD, `ROMS/ports` on muOS, `roms/ports` on Knulli and ROCKNIX.
3. Copy your `.ipa` into `galaxyonfire/ipa/`. Spaces in the name are fine.
4. Run **GalaxyOnFire-MenuMode** once. The game imports your IPA, which takes several minutes. Wait for the title menu and don't power off during the import.
5. Play with **GalaxyOnFire**.

Full step-by-step instructions are in [README_FIRST.txt](port/README_FIRST.txt).

## Controls (default `keys` profile)

| Button | Action | Button | Action |
|---|---|---|---|
| D-pad | Steer / menus | L1 / R1 | Slower / faster |
| A | Fire / select | L2 | Missiles |
| B | Pause / back | R2 | Boost |
| X | Next weapon | Select | Autopilot |
| Y | Dock | Start | Confirm / dismiss radio |
| Menu/Function | Time acceleration | Select + Start | Quit |

**No L2/R2?** The launcher detects this from PortMaster's controller mapping and switches to `gof_keys_noL2R2.gptk`, where Select is Missiles and Menu is Boost. On these devices Autopilot and Time acceleration aren't available. For your own layout, add `galaxyonfire/gof_keys_custom.gptk`; it always takes priority.

On devices with two analog sticks, the left stick strafes and controls throttle, and the right stick steers. To let the game read the controller itself instead, set the first line of `galaxyonfire/profile.txt` to `pad`.

## Two launchers, why?

| Launcher | Controller | Best for |
|---|---|---|
| `GalaxyOnFire` | Buttons are turned into keyboard keys by gptokeyb. The real pad is hidden from the game, so nothing triggers twice. | Flying on D-pad-only devices |
| `GalaxyOnFire-MenuMode` | The game reads the pad directly, one row per press. | First import, Options, Reference |

## How it works

- Godot 4 can't draw directly on these devices, so the game runs inside Westonpack (`headless noop kiosk crusty_x11egl`). If you get a black screen, try the other modes listed in `galaxyonfire/weston_mode.txt`.
- The IPA is passed to the game with its `--ipa=` option. Westonwrap splits arguments at spaces, so the launcher first renames the IPA to a name without spaces. An import is marked as done (`ipa/.imported`) only when imported data actually appears.
- Saves and the imported cache are kept in `galaxyonfire/conf/gof1-remake/`, not in a hidden system folder.
- Everything the launcher does is written to `galaxyonfire/log.txt`.

## Reporting

Open an issue using the **Device test report** form, and attach `galaxyonfire/log.txt`. Reports that it works are just as useful as bug reports. **Never attach or link your IPA or the `conf` folder.**

## Credits

- **[TheWWWorm](https://github.com/TheWWWorm)**: Galaxy on Fire native remake engine ([repo](https://github.com/TheWWWorm/galaxian), [Ko-fi](https://ko-fi.com/wwworm))
- **Fishlabs**: original game
- **PortMaster team**, **binarycounter** (Westonpack), **cbepx-me** and **kai4man** (Anbernic Stock OS MOD and its PortMaster), and the **muOS** community
- Port by **[ROARPTHEGREAT](https://github.com/ROARPTHEGREAT)**

See [CREDITS.md](CREDITS.md). This is a community port and isn't affiliated with Fishlabs or any of the projects above.

## License

The launcher scripts, button maps and docs in this repo are licensed under [MIT](LICENSE). The included engine binary in release zips is TheWWWorm's unmodified release under Apache-2.0, with its license and notices in `galaxyonfire/licenses/engine/`. Galaxy on Fire game content isn't included and isn't covered by either license.

## Main contributor

<table>
  <tr>
    <td align="center"><a href="https://github.com/ROARPTHEGREAT"><img src="https://github.com/ROARPTHEGREAT.png?size=160" alt="ROARPTHEGREAT" width="80" height="80"><br><b>ROARPTHEGREAT</b></a><br><sub>Port creator and maintainer</sub></td>
  </tr>
</table>

Want to help? Read the [contributing guide](https://github.com/ROARPTHEGREAT/.github/blob/main/CONTRIBUTING.md).

## More ports

<table>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/altos-adventure-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/6c/59/e8/6c59e8a7-4f22-b9be-1845-90068e9d3416/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Alto's Adventure</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/altos-odyssey-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/c7/ab/8b/c7ab8bfc-54af-0115-f322-fcc09edeb2b0/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Alto's Odyssey</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/portmaster-altocollection"><img src="https://cdn.cloudflare.steamstatic.com/steam/apps/2837600/header.jpg" alt="" height="56"><br><sub><b>The Alto Collection</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/darkside-detective-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/a3/20/28/a3202848-ec1c-7442-0029-b85c649d07b4/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>The Darkside Detective</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/darkside-detective-2-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/b8/10/a9/b810a9d2-15d1-09cf-684d-09a332c7f67d/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>The Darkside Detective 2</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/gtasa-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/c0/02/f2/c002f295-cf73-0278-8e73-d8d1f9e7a9af/AppIcon-0-0-1x_U007emarketing-0-7-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Grand Theft Auto: San Andreas</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/happywheels-portmaster"><img src="https://play-lh.googleusercontent.com/1kcsMeVcPtBj6bV3wQWuLBcpfdWekxjMt3eXo5dRXr9NfEt2i5lIe-mKSLrPwyfTt40Fctysl-jZnZdsiB9CkQ=s256" alt="" height="56"><br><sub><b>Happy Wheels</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/lasthorizon-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple69/v4/55/6c/6c/556c6c7f-bb08-b9d9-2821-0781a730be15/mzl.gkcplfbf.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Last Horizon</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/portmaster-mutazione"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/ab/cc/d3/abccd300-0a6c-426f-15d7-b6bf43b70bce/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Mutazione</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/pikuniku-portmaster"><img src="https://cdn.cloudflare.steamstatic.com/steam/apps/572890/header.jpg" alt="" height="56"><br><sub><b>Pikuniku</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/spacegrunts-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/a9/35/21/a9352153-73f2-292c-7a5e-002e3a1881d2/AppIcon-1x_U007emarketing-0-11-0-85-220-0.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Space Grunts</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/spacegrunts2-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/30/c8/c8/30c8c883-0025-c6aa-c382-020ff0be6798/AppIcon-1x_U007emarketing-0-11-0-85-220-0.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Space Grunts 2</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/abyssal-portmaster"><img src="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/game/ui/abyssal-icon.png" alt="" height="56"><br><sub><b>Abyssal</b></sub></a></td>
  </tr>
</table>

<div align="center">

### Follow me

[![Facebook](https://img.shields.io/badge/Facebook-1877F2?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/rafiqurrahmanpriyam) [![Instagram](https://img.shields.io/badge/Instagram-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/rafiqurrahmanpriyam) [![Reddit profile](https://img.shields.io/badge/Reddit-FF4500?style=for-the-badge&logo=reddit&logoColor=white)](https://www.reddit.com/user/Dull-Gate-9567/) [![r/RG34XXSP community](https://img.shields.io/badge/r%2FRG34XXSP-FF4500?style=for-the-badge&logo=reddit&logoColor=white)](https://www.reddit.com/r/RG34XXSP/)

If this port works for you, a star helps other players find it.

</div>
