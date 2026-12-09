#!/bin/bash
# Shared launcher logic for the Galaxy on Fire PortMaster port.
# Sourced by "Galaxy on Fire.sh" (GOF_MODE=play) and
# "Galaxy on Fire Menu Mode.sh" (GOF_MODE=menu) after control.txt is loaded.

echo "GAMEDIR=$GAMEDIR"
cd "$GAMEDIR" || { echo "ERROR: cannot cd to $GAMEDIR"; pm_message "Galaxy on Fire: folder galaxyonfire not found next to the launcher"; sleep 6; exit 1; }
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1

echo "=== Galaxy on Fire PortMaster launcher v0.1.0 ==="
echo "Mode: $GOF_MODE"
echo "Game folder: $GAMEDIR"
echo "Device: ${DEVICE_NAME:-unknown} / CFW: ${CFW_NAME:-unknown} ${CFW_VERSION:-}"
echo "CPU: ${DEVICE_CPU:-unknown}  RAM: ${DEVICE_RAM:-?} GB"
echo "Arch: ${DEVICE_ARCH:-unknown}  Screen: ${DISPLAY_WIDTH:-?}x${DISPLAY_HEIGHT:-?}  Sticks: ${ANALOG_STICKS:-?}"
grep -m1 MemTotal /proc/meminfo 2>/dev/null

# ---------------------------------------------------------------- checks
ARCH="${DEVICE_ARCH:-$(uname -m)}"
if [ "$ARCH" != "aarch64" ]; then
  pm_message "Galaxy on Fire needs a 64-bit ARM (aarch64) device. This one reports: $ARCH"
  echo "ERROR: unsupported architecture $ARCH"
  sleep 6
  exit 1
fi

if [ ! -f "$GAMEDIR/gof1.arm64" ]; then
  pm_message "Engine missing: copy gof1.arm64 into the galaxyonfire folder. See README_FIRST.txt"
  echo "ERROR: $GAMEDIR/gof1.arm64 not found"
  sleep 6
  exit 1
fi
$ESUDO chmod +x "$GAMEDIR/gof1.arm64"

# --------------------------------------------------------- weston runtime
weston_dir=/tmp/weston
weston_runtime="weston_pkg_0.2"

if [ ! -f "$controlfolder/libs/${weston_runtime}.squashfs" ]; then
  if [ ! -f "$controlfolder/harbourmaster" ]; then
    pm_message "This port needs the latest PortMaster. Open PortMaster with Wi-Fi on, then try again."
    sleep 6
    exit 1
  fi
  $ESUDO "$controlfolder/harbourmaster" --quiet --no-check runtime_check "${weston_runtime}.squashfs"
fi

if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  $ESUDO umount "${weston_dir}" 2>/dev/null
fi
$ESUDO mkdir -p "${weston_dir}"
$ESUDO mount "$controlfolder/libs/${weston_runtime}.squashfs" "${weston_dir}"

# First non-empty, non-comment line of weston_mode.txt is the display mode.
WMODE="headless noop kiosk crusty_x11egl"
if [ -f "$GAMEDIR/weston_mode.txt" ]; then
  line="$(grep -v '^[[:space:]]*#' "$GAMEDIR/weston_mode.txt" | grep -m1 '[^[:space:]]' | tr -d '\r')"
  [ -n "$line" ] && WMODE="$line"
fi
echo "Weston mode: $WMODE"

# ------------------------------------------------------------ controls
# keys: gptokeyb turns the pad into keyboard keys and the real pad is hidden
#       from the game, so nothing is pressed twice. Works on D-pad-only devices.
# pad:  the game reads the gamepad itself (right stick steers). Needs 2 sticks.
PROFILE="keys"
if [ "$GOF_MODE" = "menu" ]; then
  PROFILE="pad"
else
  if [ -f "$GAMEDIR/profile.txt" ]; then
    p="$(grep -v '^[[:space:]]*#' "$GAMEDIR/profile.txt" | grep -m1 '[^[:space:]]' | tr -d '\r[:space:]')"
    [ -n "$p" ] && PROFILE="$p"
  fi
  if [ "$PROFILE" = "auto" ]; then
    if [ "${ANALOG_STICKS:-0}" -ge 2 ] 2>/dev/null; then PROFILE="pad"; else PROFILE="keys"; fi
  fi
  case "$PROFILE" in keys|pad) ;; *) echo "Unknown profile '$PROFILE', using keys"; PROFILE="keys";; esac
fi
echo "Control profile: $PROFILE"

# List gamepads as SDL vendor/product ids, e.g. 0x0001/0x0001,0x045e/0x028e
pad_ids() {
  local ids="" name="" vendor="" product="" handlers="" line
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      I:*) vendor="$(echo "$line" | sed -n 's/.*Vendor=\([0-9a-fA-F]*\).*/\1/p')"
           product="$(echo "$line" | sed -n 's/.*Product=\([0-9a-fA-F]*\).*/\1/p')" ;;
      N:*) name="$line" ;;
      H:*) handlers="$line" ;;
      "")  if echo "$handlers" | grep -q 'js[0-9]' || echo "$name" | grep -qiE 'gamepad|joypad|joystick|controller'; then
             if ! echo "$name" | grep -qiE 'keyboard|gptokeyb'; then
               id="0x${vendor}/0x${product}"
               case ",$ids," in *",$id,"*) ;; *) ids="${ids:+$ids,}$id" ;; esac
             fi
           fi
           name=""; vendor=""; product=""; handlers="" ;;
    esac
  done < <(cat /proc/bus/input/devices 2>/dev/null; echo)
  echo "$ids"
}

GAME_ENV=()
if [ "$PROFILE" = "keys" ]; then
  HIDE="$(pad_ids)"
  echo "Hiding gamepad(s) from the game: ${HIDE:-none found}"
  if [ -n "$HIDE" ]; then
    GAME_ENV+=("SDL_JOYSTICK_BLACKLIST_DEVICES=$HIDE" "SDL_GAMECONTROLLER_IGNORE_DEVICES=$HIDE")
  fi
  # Pick the key map: your own gof_keys_custom.gptk wins; devices whose
  # controller has no L2/R2 get a layout that moves Missiles/Boost elsewhere.
  if [ -f "$GAMEDIR/gof_keys_custom.gptk" ]; then
    KEYMAP="$GAMEDIR/gof_keys_custom.gptk"
  elif [ -n "$sdl_controllerconfig" ] && ! echo "$sdl_controllerconfig" | grep -q 'lefttrigger:'; then
    KEYMAP="$GAMEDIR/gof_keys_noL2R2.gptk"
  else
    KEYMAP="$GAMEDIR/gof_keys.gptk"
  fi
  echo "Key map: $(basename "$KEYMAP")"
  $GPTOKEYB "gof1.arm64" -c "$KEYMAP" &
else
  # PortMaster's SDL_GAMECONTROLLERCONFIG_FILE is passed through by sudo and read by SDL.
  # (Passing the mapping string here would break: westonwrap splits arguments on spaces.)
  echo "Controller mapping file: ${SDL_GAMECONTROLLERCONFIG_FILE:-none}"
  # No key map: gptokeyb only provides the Select+Start quit combo here.
  $GPTOKEYB "gof1.arm64" &
fi

# ------------------------------------------------------- first-time import
# If an .ipa sits in galaxyonfire/ipa/ and it has not been imported yet,
# hand it to the game with --ipa= so no file picker is needed.
USER_ARGS=()
mkdir -p "$GAMEDIR/conf"
DATA_DIR="$GAMEDIR/conf/gof1-remake"
IPA="$(ls -1 "$GAMEDIR"/ipa/*.ipa "$GAMEDIR"/ipa/*.IPA 2>/dev/null | head -n1)"
if [ -n "$IPA" ] && [ ! -f "$GAMEDIR/ipa/.imported" ]; then
  # westonwrap runs the command through sh without quotes, so a path with
  # spaces gets cut into pieces. Rename the IPA to a name without spaces.
  base="$(basename "$IPA")"
  safe="$(printf '%s' "$base" | tr -c 'A-Za-z0-9._-' '_')"
  if [ "$base" != "$safe" ]; then
    if [ ! -e "$GAMEDIR/ipa/$safe" ] && mv "$IPA" "$GAMEDIR/ipa/$safe"; then
      echo "Renamed IPA '$base' -> '$safe' (spaces break the launch)"
      IPA="$GAMEDIR/ipa/$safe"
    fi
  fi
  # If the folder path itself has spaces, go through a link in /tmp.
  case "$IPA" in
    *[[:space:]]*) ln -sf "$IPA" /tmp/gof_import.ipa && IPA=/tmp/gof_import.ipa ;;
  esac
  echo "Importing IPA: $IPA  (first start, can take several minutes)"
  MEM_MB=$(( $(awk '/MemTotal/ {print $2}' /proc/meminfo 2>/dev/null || echo 0) / 1024 ))
  if [ "$MEM_MB" -gt 0 ] && [ "$MEM_MB" -lt 1500 ]; then
    echo "NOTE: only ${MEM_MB} MB RAM. If the import crashes, see README_FIRST.txt (IMPORT ON A PC)."
  fi
  USER_ARGS+=("--ipa=$IPA")
  IMPORTING=1
  BEFORE_KB="$(du -sk "$DATA_DIR" 2>/dev/null | cut -f1)"; BEFORE_KB="${BEFORE_KB:-0}"
fi
case "$GAMEDIR" in
  *[[:space:]]*) echo "WARNING: the game folder path has spaces; saves may not go to conf/." ;;
esac

# ---------------------------------------------------------------- launch
pm_platform_helper "$GAMEDIR/gof1.arm64" >/dev/null 2>&1

# Saves and the imported cache go to galaxyonfire/conf/gof1-remake/
$ESUDO env \
  WESTON_HEADLESS_WIDTH="${DISPLAY_WIDTH:-640}" \
  WESTON_HEADLESS_HEIGHT="${DISPLAY_HEIGHT:-480}" \
  CRUSTY_SHOW_CURSOR=0 \
  $weston_dir/westonwrap.sh $WMODE \
  XDG_DATA_HOME="$GAMEDIR/conf" \
  "${GAME_ENV[@]}" \
  "$GAMEDIR/gof1.arm64" --rendering-driver opengl3_es --fullscreen -- "${USER_ARGS[@]}"

echo "Game exited with code $?"

# Only pass --ipa once. Delete ipa/.imported to import again.
if [ "${IMPORTING:-0}" = "1" ]; then
  AFTER_KB="$(du -sk "$DATA_DIR" 2>/dev/null | cut -f1)"; AFTER_KB="${AFTER_KB:-0}"
  echo "Game data folder: ${BEFORE_KB} KB before, ${AFTER_KB} KB after"
  if [ $((AFTER_KB - BEFORE_KB)) -ge 1024 ]; then
    touch "$GAMEDIR/ipa/.imported"
    echo "Import looks done. The IPA will not be passed again (delete ipa/.imported to re-import)."
  else
    echo "Import did not seem to finish. It will be tried again on the next start."
  fi
fi

# ---------------------------------------------------------------- cleanup
# westonwrap stops Weston by itself when the game exits.
if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  $ESUDO umount "${weston_dir}" 2>/dev/null
fi
pm_finish
