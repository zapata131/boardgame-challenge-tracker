#!/bin/sh
# Rebuild every STL and preview image from tracker.scad.
# Usage: ./build.sh        (run from this folder; needs OpenSCAD on the PATH)
set -e
cd "$(dirname "$0")"

SCAD=tracker.scad
OPTS="--backend=manifold"
STL="--export-format=binstl"
IMG="--render --imgsize=1600,1100 --viewall --autocenter --colorscheme=Tomorrow"

export_part() { # <preset> <part> <output>
  echo "  $3"
  openscad $OPTS $STL -p tracker.json -P "$1" -D "part=\"$2\"" -o "$3" "$SCAD" 2>/dev/null
}

mkdir -p stl/common stl/10x10 stl/5x5 renders

echo "Shared parts"
export_part 10x10 meeple       stl/common/meeple.stl
export_part 10x10 test_coupon  stl/common/test_coupon.stl

echo "10x10 board"
export_part 10x10 board_left   stl/10x10/board_left.stl
export_part 10x10 board_right  stl/10x10/board_right.stl
export_part 10x10 stand        stl/10x10/stand.stl
export_part 10x10 meeple_plate stl/10x10/meeple_plate_x10.stl

echo "5x5 board"
export_part 5x5 board          stl/5x5/board.stl
export_part 5x5 stand          stl/5x5/stand.stl
export_part 5x5 meeple_plate   stl/5x5/meeple_plate_x5.stl

echo "Previews"
openscad $OPTS $IMG --camera=0,0,0,80,0,-20,0 -p tracker.json -P 10x10 -D 'part="preview"' -o renders/preview.png     "$SCAD" 2>/dev/null
openscad $OPTS $IMG --camera=0,0,0,80,0,-20,0 -p tracker.json -P 5x5   -D 'part="preview"' -o renders/preview_5x5.png "$SCAD" 2>/dev/null
echo "Done."
