# Changelog

## v0.1.0 – first release

- First public release: one zip for all aarch64 PortMaster devices. Confirmed on the RG34XX SP (Stock OS MOD, PortMaster 2026-10-03 MOD).
- Detects controllers without L2/R2 and switches to `gof_keys_noL2R2.gptk` (Select = Missiles, Menu = Boost).
- `gof_keys_custom.gptk`, if present, always overrides the key map.
- The log shows CPU, RAM and the key map used, plus a hint on devices with less than 1.5 GB of RAM.
- Includes engine `gof1.arm64` v1.2.0 (Godot 4.7) from TheWWWorm/galaxian.
- Two launchers: `GalaxyOnFire` (keys profile, D-pad steering) and `GalaxyOnFire-MenuMode` (native controller, for import and menus).
- The IPA in `galaxyonfire/ipa/` is imported automatically with the game's `--ipa=` option. Spaces in the IPA name are handled by renaming it, because westonwrap splits arguments at spaces.
- An import is marked as done only when imported data actually appears.
- In the keys profile the real gamepad is hidden from the game (SDL joystick blacklist), so buttons don't trigger twice.
- The controller mapping comes from PortMaster's `SDL_GAMECONTROLLERCONFIG_FILE` instead of a command-line string.
- The Weston display mode can be changed in `weston_mode.txt`, and the button layout in `profile.txt`.
- Saves and the imported cache are stored in `galaxyonfire/conf/gof1-remake/`.

### Fixed during testing (before release)
- No `log.txt` / black screen: launcher names had spaces. Renamed to `GalaxyOnFire.sh` and `GalaxyOnFire-MenuMode.sh`.
- "selected file could not be opened": the IPA path was split at spaces by westonwrap.
