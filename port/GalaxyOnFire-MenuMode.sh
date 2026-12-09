#!/bin/bash
# Galaxy on Fire 1 (native remake by TheWWWorm) - PortMaster launcher
# Menu Mode: the game reads your gamepad directly. Menus move one row per
# press, which is best for importing, Options and the Reference.
# D-pad-only devices cannot steer in this mode; use "Galaxy on Fire" to fly.



XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source "$controlfolder/control.txt"
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

SCRIPTDIR="$(cd "$(dirname "$0")" && pwd)"
if [ -d "$SCRIPTDIR/galaxyonfire" ]; then
  GAMEDIR="$SCRIPTDIR/galaxyonfire"
else
  GAMEDIR="/$directory/ports/galaxyonfire"
fi

GOF_MODE="menu"
source "$GAMEDIR/gof_launch.sh"
