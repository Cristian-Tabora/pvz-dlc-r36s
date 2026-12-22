# pvz-dlc-r36s (experimental)

PortMaster-style launcher for running a PvZ DLC Edition build on R36S (ArkOS, RK3326, 1 GB RAM).

No game files are included. Bring your own legal copy of the game and the DLC Edition patch.

## Install
1. Copy `PvZ DLC.sh` and the `pvzdlc/` folder from the release zip to `/roms2/ports/`.
2. Put your own game files in `/roms2/ports/pvzdlc/gamedata/`.
3. Put an arm64 DLC Edition build (or a PvZ-Portable aarch64 build) at `/roms2/ports/pvzdlc/bin/pvz`.
4. Launch from Ports. First launch runs `first_run_gles2.sh` once.

## What the first-run script does
- Probes the GL driver for an OpenGL ES 3.x context.
- Writes `config.env` with Mesa overrides that force ES 2.0 behaviour.
- Optionally downscales textures from your own files (`tools/downscale_textures.py`).
- Writes `.gles2_done` so it never runs again. Delete that file to re-run.

## Status
Untested on hardware. Logs go to `pvzdlc/log.txt`. Please open issues with the log.

## Credits
Engine reference: PvZ-Portable (community reimplementation). DLC Edition by its original authors.
