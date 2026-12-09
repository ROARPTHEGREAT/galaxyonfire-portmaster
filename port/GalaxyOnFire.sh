#!/bin/bash
# Galaxy on Fire 1 (native remake by TheWWWorm) - PortMaster launcher
# Play launcher. Button layout is chosen by galaxyonfire/profile.txt.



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
# Find the game folder next to this script, wherever the firmware keeps ports.
if [ -d "$SCRIPTDIR/galaxyonfire" ]; then
  GAMEDIR="$SCRIPTDIR/galaxyonfire"
else
  GAMEDIR="/$directory/ports/galaxyonfire"
fi

GOF_MODE="play"
source "$GAMEDIR/gof_launch.sh"
