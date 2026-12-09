First release of the PortMaster port of [TheWWWorm](https://github.com/TheWWWorm)'s **Galaxy on Fire 1 native remake**. **One zip for all devices.** Port by [ROARPTHEGREAT](https://github.com/ROARPTHEGREAT).

**Bring your own game:** you need your own decrypted Galaxy on Fire 1 iPhone IPA (1.1.5 is the tested version). No game content is included.

### Download
**`GalaxyOnFire-PortMaster-AllDevices-v0.1.0.zip`**, attached below. It includes the launchers and engine v1.2.0 (`gof1.arm64`). Don't use *Source code (zip)*, which has no engine.

### Status
- ✅ Runs on **RG34XX SP** (Stock OS MOD with PortMaster)
- 🟡 Likely: Anbernic H700 family (RG28XX H, RG34XX H, RG35XX 2024/H/PLUS/PRO/SP, RG40XX H/V, RGCUBEXX, RG SP)
- 🟠 Might work, slower: BatleXP G350, GKD Pixel 2
- ❓ Uncertain: RG Vita Pro, TrimUI Brick / Brick Pro / Smart Pro

Devices without L2/R2 are detected automatically (Select = Missiles, Menu = Boost). Testers wanted, see `DEVICES.txt`.

### Quick install
1. Open PortMaster once with Wi-Fi on.
2. Copy `GalaxyOnFire.sh`, `GalaxyOnFire-MenuMode.sh` and the `galaxyonfire/` folder to your ports folder.
3. Put your `.ipa` in `galaxyonfire/ipa/`.
4. Run **GalaxyOnFire-MenuMode** once to import (several minutes), then play with **GalaxyOnFire**.

Read `README_FIRST.txt` in the zip for controls and troubleshooting.

### Reporting
Open a **Device test report** issue with `galaxyonfire/log.txt` attached. Never attach your IPA or the `conf` folder.

Credits: TheWWWorm (engine, https://github.com/TheWWWorm), Fishlabs (original game), the PortMaster team, binarycounter (Westonpack), cbepx-me and kai4man (Stock OS MOD and its PortMaster), and the muOS community.
