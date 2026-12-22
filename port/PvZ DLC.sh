#!/bin/bash
DIR="/roms/ports/pvzdlc"
[ -d "$DIR" ] || DIR="/roms2/ports/pvzdlc"
cd "$DIR" || exit 1
exec > >(tee -a log.txt) 2>&1

if [ ! -f .gles2_done ]; then
  bash ./first_run_gles2.sh "$DIR" || { echo "first run failed"; exit 1; }
fi
[ -f config.env ] && . ./config.env

export SDL_GAMECONTROLLERCONFIG_FILE="/opt/inttools/gamecontrollerdb.txt"
export LD_LIBRARY_PATH="$DIR/libs:$LD_LIBRARY_PATH"

sudo chmod 666 /dev/uinput
/opt/inttools/gptokeyb -1 pvz -c "$DIR/pvzdlc.gptk" &
GPT=$!
cd gamedata && "$DIR/bin/pvz"
kill $GPT 2>/dev/null
sudo systemctl restart oga_events &
