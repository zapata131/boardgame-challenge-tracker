#!/bin/sh
# Rebuild every STL and preview image from tracker.scad.
# Usage: ./build.sh        (run from this folder; needs OpenSCAD on the PATH)
set -e
cd "$(dirname "$0")"

SCAD=tracker.scad
OPTS="--backend=manifold"
STL="--export-format=binstl"
IMG="--render --imgsize=1600,1100 --viewall --autocenter --colorscheme=Tomorrow"

export_part() { # <preset> <part> <output> [extra -D options]
  echo "  $3"
  openscad $OPTS $STL -p tracker.json -P "$1" -D "part=\"$2\"" $4 -o "$3" "$SCAD" 2>/dev/null
}
PLAIN="-D col_numbers=false"
EMB='-D magnet_mode="embedded"'

mkdir -p stl/common stl/10x10 stl/5x5 renders
mkdir -p stl/common/embedded-magnets stl/10x10/embedded-magnets stl/5x5/embedded-magnets

echo "Shared parts"
export_part 10x10 meeple       stl/common/meeple.stl
export_part 10x10 test_coupon  stl/common/test_coupon.stl

echo "10x10 board"
export_part 10x10 board_left   stl/10x10/board_left.stl
export_part 10x10 board_right  stl/10x10/board_right.stl
export_part 10x10 board_left   stl/10x10/board_left_no_numbers.stl  "$PLAIN"
export_part 10x10 board_right  stl/10x10/board_right_no_numbers.stl "$PLAIN"
export_part 10x10 stand        stl/10x10/stand.stl
export_part 10x10 meeple_plate stl/10x10/meeple_plate_x10.stl

echo "5x5 board"
export_part 5x5 board          stl/5x5/board.stl
export_part 5x5 board          stl/5x5/board_no_numbers.stl "$PLAIN"
export_part 5x5 stand          stl/5x5/stand.stl
export_part 5x5 meeple_plate   stl/5x5/meeple_plate_x5.stl

echo "Embedded-magnet variants (pause the print to insert magnets)"
export_part 10x10 meeple       stl/common/embedded-magnets/meeple.stl                "$EMB"
export_part 10x10 test_coupon  stl/common/embedded-magnets/test_coupon.stl           "$EMB"
export_part 10x10 board_left   stl/10x10/embedded-magnets/board_left.stl             "$EMB"
export_part 10x10 board_right  stl/10x10/embedded-magnets/board_right.stl            "$EMB"
export_part 10x10 board_left   stl/10x10/embedded-magnets/board_left_no_numbers.stl  "$EMB $PLAIN"
export_part 10x10 board_right  stl/10x10/embedded-magnets/board_right_no_numbers.stl "$EMB $PLAIN"
export_part 10x10 meeple_plate stl/10x10/embedded-magnets/meeple_plate_x10.stl       "$EMB"
export_part 5x5 board          stl/5x5/embedded-magnets/board.stl                    "$EMB"
export_part 5x5 board          stl/5x5/embedded-magnets/board_no_numbers.stl         "$EMB $PLAIN"
export_part 5x5 meeple_plate   stl/5x5/embedded-magnets/meeple_plate_x5.stl          "$EMB"

echo "Previews"
openscad $OPTS $IMG --camera=0,0,0,80,0,-20,0 -p tracker.json -P 10x10 -D 'part="preview"' -o renders/preview.png     "$SCAD" 2>/dev/null
openscad $OPTS $IMG --camera=0,0,0,80,0,-20,0 -p tracker.json -P 5x5   -D 'part="preview"' -o renders/preview_5x5.png "$SCAD" 2>/dev/null
openscad $OPTS $IMG --camera=0,0,0,80,0,-20,0 -p tracker.json -P 10x10 -D 'part="preview"' $PLAIN -o renders/preview_no_numbers.png     "$SCAD" 2>/dev/null
openscad $OPTS $IMG --camera=0,0,0,80,0,-20,0 -p tracker.json -P 5x5   -D 'part="preview"' $PLAIN -o renders/preview_5x5_no_numbers.png "$SCAD" 2>/dev/null

# Per-part images. Each one renders a small wrapper file that includes tracker.scad.
# Presets don't reach included files, so the 5x5 image sets rows and cols directly.
render_piece() { # <output name> <camera> <scad body> [extra -D options]
  echo "  renders/pieces/$1.png"
  printf 'include <tracker.scad>\n%s\n' "$3" > _piece.scad
  openscad $OPTS --render --imgsize=1400,1000 --colorscheme=Tomorrow $4 \
    --camera="$2" -D 'part="none"' -o "renders/pieces/$1.png" _piece.scad 2>/dev/null
  rm -f _piece.scad
}
GREY='color("#8a9099")'
FIT="--viewall --autocenter"
mkdir -p renders/pieces
echo "Part images"
render_piece board_left      "0,0,0,40,0,15,0"   "$GREY board_left();"       "$FIT"
render_piece board_right     "0,0,0,40,0,15,0"   "$GREY board_right();"      "$FIT"
render_piece board_5x5       "0,0,0,40,0,15,0"   "$GREY board_full();"       "$FIT -D rows=5 -D cols=5"
render_piece stand           "0,0,0,65,0,40,0"   'color("DimGray") stand();' "$FIT"
render_piece meeple          "0,0,0,50,0,30,0"   'color("RoyalBlue") meeple3d();' "$FIT"
render_piece meeple_back     "0,0,0,50,0,30,0"   'color("RoyalBlue") rotate([180,0,0]) meeple3d();' "$FIT"
render_piece meeple_plate    "0,0,0,55,0,25,0"   'color("DeepPink") meeple_plate(10);' "$FIT"
render_piece test_coupon     "0,0,0,45,0,20,0"   "$GREY test_coupon();"      "$FIT"
render_piece joint_closeup   "170,25,0,50,0,25,110" "$GREY { board_left(); translate([12,0,0]) board_right(); }"
render_piece section_magnets "0,0,0,60,0,15,0"   "$GREY difference(){ test_coupon(); translate([-1,-50,-1]) cube([200,50+pitch_y/2+3,20]); }" "$FIT"
render_piece section_embedded "0,0,0,60,0,15,0"  "$GREY difference(){ test_coupon(); translate([-1,-50,-1]) cube([200,50+pitch_y/2+3,20]); } color(\"RoyalBlue\") translate([90,6,0]) difference(){ meeple3d(); translate([-20,-40,-1]) cube([40,40,20]); }" "$FIT -D magnet_mode=\"embedded\""
render_piece logo_board      "62,215,7,40,0,0,320" "$GREY board_left();"
render_piece logo_stand      "90,0,10,75,0,-10,180" "$GREY stand();"
echo "Done."
