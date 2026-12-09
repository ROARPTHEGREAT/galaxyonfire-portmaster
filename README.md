# Galaxy on Fire (Native Remake) – PortMaster port

A PortMaster port of [TheWWWorm](https://github.com/TheWWWorm)'s [Galaxy on Fire 1 native remake](https://github.com/TheWWWorm/galaxian) for 64-bit Linux handhelds. **One zip for all devices**: the launcher adapts to the screen, buttons and chip it finds.

Port by **[ROARPTHEGREAT](https://github.com/ROARPTHEGREAT)**.

**Bring your own game.** This port includes the launchers and the remake engine. It contains no Galaxy on Fire content. You need your own decrypted Galaxy on Fire 1 iPhone IPA (1.1.5 is the tested version).

| | |
|---|---|
| Status | **Runs on RG34XX SP** (Stock OS MOD v3.9.8+ with PortMaster) |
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
