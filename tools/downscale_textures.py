#!/usr/bin/env python3
"""Downscale PNG textures in YOUR OWN game folder. Backs up originals once."""
import sys, shutil
from pathlib import Path
try:
    from PIL import Image
except ImportError:
    sys.exit('Pillow not installed')

root = Path(sys.argv[1]); scale = float(sys.argv[2])
backup = root.parent / (root.name + '_orig_png')
for p in root.rglob('*.png'):
    rel = p.relative_to(root)
    b = backup / rel
    if not b.exists():
        b.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(p, b)
    im = Image.open(b)
    w, h = im.size
    im.resize((max(1, int(w*scale)), max(1, int(h*scale))), Image.LANCZOS).save(p, optimize=True)
print('done')
