// =====================================================================
//  10x10 Board Game Challenge Tracker
//  For Prusa MK4S (bed 250 x 210 mm)
//
//  Presets (tracker.json): "10x10" (default) and "5x5".
//    openscad -p tracker.json -P 5x5 -D 'part="board"' -o board.stl tracker.scad
//
//  Parts (choose with `part`, or from the command line with -D part="..."):
//    preview       - assembled view with stand and meeples (not for printing)
//    board         - whole board in one piece (only if it fits the bed, e.g. 5x5)
//    board_left    - left half: name labels + first columns (large boards)
//    board_right   - right half: remaining columns (large boards)
//    meeple        - one meeple
//    meeple_plate  - one row's worth of meeples (plate_count, default = cols)
//    stand         - cradle the board sits in
//    test_coupon   - small piece to test meeple, magnet and label fit
//
//  All dimensions in mm. Change the parameters below, then re-export.
// =====================================================================

part = "preview"; // [preview, board, board_left, board_right, meeple, meeple_plate, stand, test_coupon]

/* [Grid] */
rows        = 10;
cols        = 10;
pitch_x     = 22;     // centre-to-centre spacing of pockets, horizontal
pitch_y     = 21;     // centre-to-centre spacing of pockets, vertical

/* [Board] */
board_t      = 7;     // total board thickness
margin_side  = 10;    // left and right border
margin_tb    = 14;    // top and bottom border (holds the joint knobs)
corner_r     = 4;     // outer corner radius

/* [Name labels] */
label_w      = 60;    // width of each name recess
label_h      = 18;    // height of each name recess
label_depth  = 1.0;   // recess depth: match your whiteboard sheet thickness
label_gap    = 6;     // space between labels and the meeple grid

/* [Meeples] */
meeple_size  = 16;    // overall width and height of a meeple
meeple_t     = 6;     // meeple thickness
pocket_depth = 3;     // how deep a meeple sits in the board
pocket_clear = 0.3;   // gap around the meeple, per side
plate_count  = 0;     // meeples per plate; 0 = one per column

/* [Magnets] */
use_magnets  = true;
magnet_d     = 6;     // 6 x 2 mm neodymium discs by default
magnet_h     = 2;
magnet_fit   = 0.2;   // added to diameter (0.15 = press fit, 0.3 = glue fit)
// open:     magnet holes open at the pocket floor / meeple base; glue magnets in after printing.
// embedded: closed pockets for the magnets; pause the print, drop the magnets in, resume.
magnet_mode  = "open"; // [open, embedded]
embed_fit    = 0.3;   // added to diameter for embedded magnets, so they drop in freely
layer_h      = 0.2;   // print layer height; embedded pockets line up with it
board_cover  = 0.6;   // plastic over embedded board magnets (pocket floor skin)
meeple_floor = 0.4;   // plastic under embedded meeple magnets (meeple base skin)

/* [Split joint] */
split_after_col = 4;  // board splits between this column and the next
joint_clear  = 0.15;  // gap in the puzzle-knob joint, per side
knob_d       = 7;     // puzzle knob head diameter
knob_neck    = 4;     // puzzle knob neck width
knob_reach   = 7;     // how far the knob reaches into the right half (keeps clear of column numbers)

/* [Stand] */
stand_len    = 180;   // length of the cradle
stand_tilt   = 12;    // lean-back angle, degrees
stand_slot_clear = 0.6;

/* [Logo] */
logo_file        = "assets/lamatatena.svg";
logo_aspect      = 6.429;  // width / height of the logo artwork
icon_file        = "assets/matatena_icon.svg";
icon_aspect      = 1.010;  // width / height of the matatena (jack) icon
// What goes in the top border above the name column:
//   logo: the La Matatena logo artwork (name and matatena)
//   icon: only the matatena, the jack symbol from the logo
//   text: a word in a plain bold font (board_text)
//   none: nothing
board_header     = "logo";   // [logo, icon, text, none]
board_logo_h     = 11;       // logo height on the board (the border is 14 mm)
board_icon_h     = 12;       // icon height on the board
icon_align       = "left";   // [left: flush with the left edge of the name labels, center: centred over them]
board_text       = "LA MATATENA";
board_text_w     = 68;       // text width; the height follows from the text
board_text_font  = "Liberation Sans:style=Bold";  // bundled with OpenSCAD
board_logo_raise = 0.6;      // how far the logo, text, and numbers stand out from the face
board_logo_pos   = "labels"; // [labels: above the name column, right: above the last columns]
stand_logo       = true;     // engraved logo on the front of the stand
stand_logo_h     = 7;
stand_logo_depth = 0.6;

/* [Column numbers] */
col_numbers  = true;      // raised 1..cols above each column, same height as the logo
number_size  = 7;         // text size; digits come out about 5 mm tall
number_font  = "Liberation Sans:style=Bold";  // bundled with OpenSCAD

$fn = 48;
$logo = true;   // preview turns this off and draws the logo in its own color

// ----------------- Derived values -----------------
grid_x0  = margin_side + label_w + label_gap;
board_w  = grid_x0 + cols * pitch_x + margin_side;
board_h  = 2 * margin_tb + rows * pitch_y;
split_x  = grid_x0 + split_after_col * pitch_x;
floor_z  = board_t - pocket_depth;

function cell_x(c) = grid_x0 + (c + 0.5) * pitch_x;
function cell_y(r) = margin_tb + (r + 0.5) * pitch_y;

// Centre of the board header: in the top border, above the name labels or the grid.
board_header_w = board_header == "text" ? board_text_w
               : board_header == "icon" ? board_icon_h * icon_aspect
               : board_logo_h * logo_aspect;
logo_cx = board_logo_pos == "right" ? board_w - margin_side - board_header_w / 2
        : board_header == "icon" && icon_align == "left" ? margin_side + board_header_w / 2
        : margin_side + label_w / 2;
logo_cy = board_h - margin_tb / 2;
if (board_header != "none" && col_numbers && board_logo_pos == "right")
    echo("WARNING: board_logo_pos = \"right\" overlaps the column numbers; set col_numbers = false.");
if (board_header != "none" && col_numbers && logo_cx + board_header_w / 2 > cell_x(0) - 5)
    echo("WARNING: the board header reaches the first column number; make it smaller.");

// Does the whole board fit the MK4S bed (250 x 210, with a little margin)?
one_piece = max(board_w, board_h) <= 245 && min(board_w, board_h) <= 205;

echo(str("Board size: ", board_w, " x ", board_h, " mm"));
if (one_piece) echo("Fits the bed in one piece: use part=\"board\"");
else echo(str("Too big for one piece. Left half: ", split_x + knob_reach,
               " mm wide, right half: ", board_w - split_x, " mm wide"));

// =====================================================================
//  Meeple
// =====================================================================

// Classic meeple outline, drawn in a 16 x 16 box centred on the origin.
module meeple_raw() {
    difference() {
        union() {
            translate([0, 4.7]) circle(r = 3.3);                 // head
            hull() {                                             // arms + shoulders
                translate([-6.1, 1.0]) circle(r = 1.9);
                translate([ 6.1, 1.0]) circle(r = 1.9);
                translate([ 0,   1.5]) circle(r = 3.5);
            }
            hull() {                                             // body + legs
                translate([ 0,    0  ]) circle(r = 3.6);
                translate([-5.0, -6.0]) circle(r = 2.0);
                translate([ 5.0, -6.0]) circle(r = 2.0);
            }
        }
        hull() {                                                 // gap between legs
            translate([0, -5.0]) circle(r = 1.4);
            translate([0, -8.9]) circle(r = 2.6);
        }
    }
}

module meeple2d() {
    s = meeple_size / 16;
    scale([s, s])
        offset(r = 0.6) offset(r = -1.2) offset(r = 0.6)   // soften all corners
            meeple_raw();
}

module meeple3d() {
    top_ch  = 0.8;    // rounded-ish top edge
    steps   = 4;
    foot_ch = 0.3;    // small bottom chamfer against elephant foot
    difference() {
        union() {
            linear_extrude(0.4) offset(delta = -foot_ch) meeple2d();
            translate([0, 0, 0.4]) linear_extrude(meeple_t - top_ch - 0.4) meeple2d();
            for (i = [1 : steps])
                translate([0, 0, meeple_t - top_ch + (i - 1) * top_ch / steps])
                    linear_extrude(top_ch / steps)
                        offset(r = -i * top_ch / steps) meeple2d();
        }
        if (use_magnets && magnet_mode == "embedded")
            translate([0, 0, meeple_floor])
                cylinder(d = magnet_d + embed_fit, h = magnet_h + 0.2);
        else if (use_magnets)
            translate([0, 0, -0.01]) cylinder(d = magnet_d + magnet_fit, h = magnet_h + 0.2);
    }
}

// Pause heights for embedded magnets: the first layer that closes over the magnet.
board_pause_z  = floor_z - board_cover + layer_h;
meeple_pause_z = meeple_floor + magnet_h + 0.2 + layer_h;
if (use_magnets && magnet_mode == "embedded")
    echo(str("Embedded magnets: pause the board at ", board_pause_z,
             " mm and the meeples at ", meeple_pause_z, " mm"));

module meeple_plate(n = 10) {
    per_row = 5;
    sp = meeple_size + 4;
    for (i = [0 : n - 1])
        translate([(i % per_row) * sp, floor(i / per_row) * sp, 0]) meeple3d();
}

// =====================================================================
//  Board
// =====================================================================

module rounded_rect(w, h, r) {
    translate([r, r]) offset(r = r) square([w - 2 * r, h - 2 * r]);
}

module pocket() {
    translate([0, 0, floor_z])
        linear_extrude(pocket_depth + 0.01) offset(delta = pocket_clear) meeple2d();
    if (use_magnets && magnet_mode == "embedded")
        translate([0, 0, floor_z - board_cover - magnet_h - 0.2])
            cylinder(d = magnet_d + embed_fit, h = magnet_h + 0.2);
    else if (use_magnets)
        translate([0, 0, floor_z - magnet_h - 0.2])
            cylinder(d = magnet_d + magnet_fit, h = magnet_h + 0.21);
}

module label_recess() {
    translate([0, 0, board_t - label_depth])
        linear_extrude(label_depth + 0.01) square([label_w, label_h], center = true);
}

module board_full() {
    difference() {
        linear_extrude(board_t) rounded_rect(board_w, board_h, corner_r);
        for (r = [0 : rows - 1]) {
            translate([margin_side + label_w / 2, cell_y(r), 0]) label_recess();
            for (c = [0 : cols - 1])
                translate([cell_x(c), cell_y(r), 0]) pocket();
        }
    }
    if (board_header != "none" && $logo) board_logo3d();
    if (col_numbers && $logo) col_numbers3d();
}

// Raised column numbers in the top border, centred over each column and level with
// the logo, so one colour change prints both.
module col_numbers3d() {
    for (c = [0 : cols - 1])
        translate([cell_x(c), logo_cy, board_t - 0.01])
            linear_extrude(board_logo_raise + 0.01)
                text(str(c + 1), size = number_size, font = number_font,
                     halign = "center", valign = "center");
}

// Logo artwork, centred on the origin, h mm tall.
module logo2d(h) {
    translate([-h * logo_aspect / 2, -h / 2])
        resize([h * logo_aspect, h]) import(logo_file);
}

module board_header2d() {
    if (board_header == "text")
        resize([board_text_w, 0], auto = true)
            text(board_text, size = 10, font = board_text_font,
                 halign = "center", valign = "center");
    else if (board_header == "icon")
        translate([-board_icon_h * icon_aspect / 2, -board_icon_h / 2])
            resize([board_icon_h * icon_aspect, board_icon_h]) import(icon_file);
    else if (board_header == "logo")
        logo2d(board_logo_h);
}

module board_logo3d() {
    translate([logo_cx, logo_cy, board_t - 0.01])
        linear_extrude(board_logo_raise + 0.01) board_header2d();
}

// Puzzle knobs sit in the top and bottom borders, clear of the pockets.
// The halves join like jigsaw pieces: the right half is lowered onto the knobs
// from above. Don't add pins across the seam; they would block that motion.
knob_ys = [margin_tb / 2, board_h - margin_tb / 2];

module knob2d(grow = 0) {
    for (y = knob_ys) offset(delta = grow) {
        translate([split_x + knob_reach - knob_d / 2, y]) circle(d = knob_d);
        translate([split_x - 1, y - knob_neck / 2]) square([knob_reach - knob_d / 2 + 1, knob_neck]);
    }
}

module board_left() {
    intersection() {
        board_full();
        translate([0, 0, -1]) linear_extrude(board_t + 2) union() {
            translate([-1, -1]) square([split_x + 1, board_h + 2]);
            knob2d(-joint_clear / 2);
        }
    }
}

module board_right() {
    intersection() {
        board_full();
        translate([0, 0, -1]) linear_extrude(board_t + 2) difference() {
            translate([split_x, -1]) square([board_w - split_x + 1, board_h + 2]);
            knob2d(joint_clear / 2);
        }
    }
}

// =====================================================================
//  Stand (cradle): print lying on its long flat base, no supports
// =====================================================================

module stand2d() {
    t      = tan(stand_tilt);
    slot_w = (board_t + stand_slot_clear) / cos(stand_tilt);  // horizontal slot width
    s0     = 4;                                               // slot floor height
    fy     = function(z) 12 + (z - s0) * t;                   // slot front face
    by     = function(z) 12 + slot_w + (z - s0) * t;          // slot back face
    lip_top  = 14;
    back_top = 36;
    base_d   = 58;

    difference() {
        union() {
            square([base_d, s0]);                                          // floor
            polygon([[0, 0], [fy(0), 0], [fy(lip_top), lip_top],
                     [4, lip_top], [0, lip_top - 4]]);                     // front lip
            polygon([[by(0), 0], [base_d, 0], [base_d, s0],
                     [by(back_top) + 7, back_top], [by(back_top), back_top]]); // back support
        }
        polygon([[fy(s0), s0], [by(s0), s0],
                 [by(back_top + 5), back_top + 5], [fy(back_top + 5), back_top + 5]]);
    }
}

module stand() {
    difference() {
        rotate([90, 0, 90]) linear_extrude(stand_len) stand2d();
        // Engraved logo on the flat part of the front face (below the lip chamfer).
        if (stand_logo)
            translate([stand_len / 2, stand_logo_depth, 5])
                rotate([90, 0, 0]) linear_extrude(stand_logo_depth + 0.01) logo2d(stand_logo_h);
    }
}

// =====================================================================
//  Test coupon: two pockets + part of a label recess
// =====================================================================

module test_coupon() {
    x0 = margin_side + label_w - 20;
    x1 = grid_x0 + 2 * pitch_x + 2;
    y1 = margin_tb + pitch_y + 2;
    translate([-x0, -(margin_tb - 3), 0])
        intersection() {
            board_full();
            translate([x0, margin_tb - 3, -1]) cube([x1 - x0, y1 - (margin_tb - 3), board_t + 2]);
        }
}

// =====================================================================
//  Preview
// =====================================================================

row_colours = ["MediumPurple", "LightSkyBlue", "LimeGreen", "RoyalBlue", "DeepPink",
               "White", "Pink", "Gold", "Orange", "Red"];
demo_counts = [4, 3, 4, 5, 5, 4, 5, 4, 5, 3];

module preview() {
    tilt = stand_tilt;
    // stand, centred under the board
    color("DimGray") translate([(board_w - stand_len) / 2, 0, 0]) stand();
    // board, standing in the slot and leaning back
    translate([0, 12 + 0.3, 4]) rotate([90 - tilt, 0, 0]) translate([0, 0, -board_t]) {
        if (one_piece) color("#222") board_full($logo = false);
        else { color("#222") board_left($logo = false); color("#2a2a2a") board_right($logo = false); }
        if (board_header != "none") color("WhiteSmoke") board_logo3d();
        if (col_numbers) color("WhiteSmoke") col_numbers3d();
        // whiteboard sheets
        for (r = [0 : rows - 1])
            color("WhiteSmoke") translate([margin_side + label_w / 2, cell_y(r), board_t - label_depth])
                linear_extrude(label_depth) square([label_w - 0.6, label_h - 0.6], center = true);
        // a few meeples
        for (r = [0 : rows - 1]) for (c = [0 : min(demo_counts[r % 10], cols) - 1])
            color(row_colours[r % 10]) translate([cell_x(c), cell_y(rows - 1 - r), floor_z]) meeple3d();
    }
}

// =====================================================================
//  Output (print parts are rotated to fit the 250 x 210 bed)
// =====================================================================

if (part == "preview")      preview();
if (part == "board") {
    if (one_piece) board_full();
    else assert(false, "Board is too big for the bed in one piece: export board_left and board_right instead.");
}
if (part == "board_left")   translate([board_h, 0, 0]) rotate([0, 0, 90]) board_left();
if (part == "board_right")  translate([board_h, -split_x, 0]) rotate([0, 0, 90]) board_right();
if (part == "halves_flat")  { board_left(); translate([10, 0, 0]) board_right(); }   // inspection only
if (part == "meeple")       meeple3d();
if (part == "meeple_plate") meeple_plate(plate_count > 0 ? plate_count : cols);
if (part == "stand")        stand();
if (part == "test_coupon")  test_coupon();
