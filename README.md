# Board Game Challenge Tracker

[![OpenSCAD](https://img.shields.io/badge/OpenSCAD-parametric-F9D72C?logo=openscad&logoColor=black)](tracker.scad)
[![Printer](https://img.shields.io/badge/printer-Prusa%20MK4S-FA6831)](#slicer-settings)
[![Material](https://img.shields.io/badge/material-PLA-4CAF50)](#slicer-settings)
[![Supports](https://img.shields.io/badge/supports-none-brightgreen)](#slicer-settings)
[![Versions](https://img.shields.io/badge/versions-10x10%20%7C%205x5-blueviolet)](#board-game-challenge-tracker)
[![STL files](https://img.shields.io/badge/STL-ready%20to%20print-informational)](stl)
[![Magnets](https://img.shields.io/badge/magnets-6%20%C3%97%202%20mm-lightgrey)](#shopping-list)
[![Last commit](https://img.shields.io/github/last-commit/zapata131/boardgame-challenge-tracker)](https://github.com/zapata131/boardgame-challenge-tracker/commits/main)

A display board for a board game challenge. Write the game names on small whiteboard
strips set into the board, and track each play with a magnetic meeple. There are two
versions, both sized for a **Prusa MK4S** (250 × 210 mm bed):

| | **10x10** | **5x5** |
| --- | --- | --- |
| Challenge | 10 games, 10 plays each | 5 games, 5 plays each |
| Board size | 306 × 238 × 7 mm | 196 × 133 × 7 mm |
| Board pieces | 2 halves, glued together | 1 piece, no joining |
| Meeples | 100 (10 colours × 10) | 25 (5 colours × 5) |
| Magnets | 200 | 50 |
| Approx. PLA, board and stand | 265–325 g | 120–155 g |

<table>
<tr>
<td><img src="renders/preview.png" width="420"><br><b>10x10</b></td>
<td><img src="renders/preview_5x5.png" width="420"><br><b>5x5</b></td>
</tr>
</table>

Both versions use the same meeples, magnets, pocket size, label size, slicer settings,
and assembly steps. The only differences are the board, the stand length, and that the
10x10 board has to be joined.

## Contents

- [Files](#files)
- [Shopping list](#shopping-list)
- [Print order](#print-order)
- [Slicer settings](#slicer-settings)
- [Assembly](#assembly)
- [Troubleshooting](#troubleshooting)
- [Customizing the design](#customizing-the-design)
- [Design reference](#design-reference)

## Files

### Shared by both versions: `stl/common/`

| File | Part | Size (mm) | Approx. PLA |
| --- | --- | --- | --- |
| `test_coupon.stl` | Test piece: 2 pockets and part of a label recess | 72 × 26 × 7 | 10 g |
| `meeple.stl` | Single meeple, for spares or testing | 16 × 16 × 6 | about 1 g |

### 10x10 version: `stl/10x10/`

| File | Part | Size (mm) | Qty | Approx. PLA |
| --- | --- | --- | --- | --- |
| `board_left.stl` | Name labels and columns 1–4 | 238 × 172 × 7 | 1 | 110–130 g |
| `board_right.stl` | Columns 5–10 | 238 × 142 × 7 | 1 | 95–115 g |
| `stand.stl` | Cradle, leans the board back 12° | 180 × 58 × 36 | 1 | 60–80 g |
| `meeple_plate_x10.stl` | 10 meeples | 96 × 36 × 6 | 10, one per colour | about 10 g each |

### 5x5 version: `stl/5x5/`

| File | Part | Size (mm) | Qty | Approx. PLA |
| --- | --- | --- | --- | --- |
| `board.stl` | Whole board: 5 name labels and a 5 × 5 grid | 196 × 133 × 7 | 1 | 70–90 g |
| `stand.stl` | Cradle, leans the board back 12° | 140 × 58 × 36 | 1 | 50–65 g |
| `meeple_plate_x5.stl` | 5 meeples | 96 × 16 × 6 | 5, one per colour | about 5 g each |

> [!NOTE]
> These filament weights are estimates from the model volume. PrusaSlicer gives exact
> weight and print time once you slice.

<table>
<tr>
<td><img src="renders/pieces/board_left.png" width="260"><br><code>10x10/board_left</code></td>
<td><img src="renders/pieces/board_right.png" width="260"><br><code>10x10/board_right</code></td>
<td><img src="renders/pieces/board_5x5.png" width="260"><br><code>5x5/board</code></td>
</tr>
<tr>
<td><img src="renders/pieces/meeple.png" width="260"><br><code>meeple</code> (top)</td>
<td><img src="renders/pieces/meeple_back.png" width="260"><br><code>meeple</code> (magnet side)</td>
<td><img src="renders/pieces/stand.png" width="260"><br><code>stand</code></td>
</tr>
</table>

## Shopping list

| Item | 10x10 | 5x5 | Notes |
| --- | --- | --- | --- |
| Neodymium disc magnets, **6 × 2 mm** | 200 | 50 | Half go in the board, half in the meeples. Buy a few spares. |
| CA glue (superglue), gel type | 1 | 1 | For the magnets, and the seam on the 10x10. |
| Whiteboard sheet, cut into 60 × 18 mm strips | 10 strips | 5 strips | Self-adhesive dry-erase vinyl or thin magnetic whiteboard sheet. See [label depth](#label-recess-depth). |
| 1.75 mm filament offcuts, 15 mm long | 3 | — | Alignment pins for the 10x10 seam. |
| PLA: a main colour, plus one colour per game | 10 colours | 5 colours | Matte black on the board looks like the reference photo. |

## Print order

Always start with the test piece. It takes about 15 minutes and tells you whether the
board will fit your meeples, magnets, and label sheet before you commit to a long print.

**10x10**

1. `common/test_coupon.stl` and `common/meeple.stl`. Do the [fit check](#1-fit-check).
2. `10x10/board_left.stl`, the longest print.
3. `10x10/board_right.stl`.
4. `10x10/stand.stl`.
5. `10x10/meeple_plate_x10.stl` × 10, one per colour.

**5x5**

1. `common/test_coupon.stl` and `common/meeple.stl`. Do the [fit check](#1-fit-check).
2. `5x5/board.stl`.
3. `5x5/stand.stl`.
4. `5x5/meeple_plate_x5.stl` × 5, one per colour.

> [!TIP]
> The 5x5 board and stand fit on the bed together, so you can print them in one job. Put
> both in PrusaSlicer and press **Arrange** (A).

## Slicer settings

Start from the stock **Original Prusa MK4S** printer profile and **Prusament PLA** (or
Generic PLA) filament profile in PrusaSlicer. Then change only the settings below. They
apply to both versions.

### Boards and test coupon

| Setting | Value | Why |
| --- | --- | --- |
| Print profile | **0.20mm STRUCTURAL** (or SPEED if you're in a hurry) | The 1.0 mm label recess and 3.0 mm pockets are exact multiples of 0.2 mm. |
| Orientation | As exported: front face up, flat back on the bed | No supports. The pockets and recesses open upward. |
| Perimeters | 3 | Gives stiff walls around every pocket. |
| Top solid layers | 5 | Gives a clean front face. |
| Infill | 15% gyroid | Plenty for a wall or shelf piece. |
| Top fill pattern | Monotonic | Gives an even sheen across the front face. |
| Supports | None | |
| Brim | None | PLA on PEI doesn't need it. Add a 3 mm brim if the corners lift. |
| Ironing (optional) | On, **All top surfaces** | Smooths the label floors so the stickers adhere better. Adds noticeable print time. |

> [!TIP]
> **Two-colour trick.** In PrusaSlicer's layer slider, add a **colour change (M600) at
> 4.2 mm**. Everything up to the pocket floors prints in the first colour (for example
> white). Everything above prints in the second (for example black). Each empty pocket
> then shows a contrasting floor, similar to the reference photo.

**Before printing:** wash the steel sheet with warm water and dish soap. Large flat
parts are the first to show adhesion problems from fingerprints. Either sheet works:
textured PEI gives the back a nice finish, and smooth PEI gives a glossy back.

### Stand

| Setting | Value |
| --- | --- |
| Print profile | 0.20mm SPEED |
| Orientation | As exported: lying on its long flat base. The slot opens upward. |
| Perimeters | 3 |
| Infill | 15% gyroid |
| Supports | None. The slot walls lean only 12°. |

### Meeples

| Setting | Value | Why |
| --- | --- | --- |
| Print profile | **0.20mm STRUCTURAL** | The rounded top edge is made of 0.2 mm steps, so each step lines up with a layer. |
| Orientation | As exported: magnet hole facing down | The hole opens onto the bed, so there's nothing to bridge. |
| Perimeters | 3 | At this size the meeples come out almost solid, so they feel weighty. |
| Infill | 20% | |
| Elephant foot compensation | Leave at the profile default | The meeples also have a 0.3 mm bottom chamfer. |
| Supports | None | |

Print **one plate per colour**. To print more at once, duplicate the plate in
PrusaSlicer (right-click, Add instance), but every meeple in one print comes out in the
same colour.

## Assembly

The steps are the same for both versions, except that [step 4](#4-join-the-two-halves-10x10-only)
applies only to the 10x10.

### 1. Fit check

Use the test coupon and one meeple.

- [ ] A meeple drops into a pocket with your fingers and lifts out easily.
- [ ] A magnet presses into the coupon's hole with firm thumb pressure, or slips in
      with a little play if you plan to glue it.
- [ ] A piece of your whiteboard sheet sits in the label recess at the depth you want.

If any of these fail, see [Troubleshooting](#troubleshooting).

### 2. Install the board magnets

1. Stack all your magnets into one column. In a stack, every magnet's top face is the
   same pole.
2. Put a small drop of CA glue in a pocket's magnet hole. Slide the top magnet off the
   stack sideways, keep it the same way up, and press it into the hole.
3. Repeat for every pocket (100 on the 10x10, 25 on the 5x5), always taking the next
   magnet from the top of the stack and never flipping it.

> [!IMPORTANT]
> Every board magnet must have the same pole facing out. If one is flipped, that pocket
> will push meeples away instead of holding them.

### 3. Install the meeple magnets, using the board as a guide

This method sets the meeple magnets the right way round automatically:

1. Place a loose magnet on top of a board magnet that's already installed. It snaps on
   facing the right way.
2. Put a drop of CA glue in a meeple's magnet hole.
3. Lower the meeple, magnet hole down, onto the loose magnet in the pocket. Press, wait
   about 30 seconds, then lift the meeple straight out. The magnet comes with it,
   glued in correctly.
4. Wipe away any glue squeeze-out before it reaches the board. A little petroleum jelly
   on the pocket floor stops a meeple from being accidentally glued in.

### 4. Join the two halves (10x10 only)

Skip this step for the 5x5. It's already one piece.

1. Dry-fit first. Push the two puzzle knobs of `board_left` into the sockets on
   `board_right` and check that the front faces are flush. If a knob is tight, sand it
   lightly.
2. Cut 3 pieces of 1.75 mm filament, about 15 mm long. Glue them into the 3 pin holes on
   the left half's seam edge so 7–8 mm sticks out.
3. Put CA gel along the seam edge and around the knobs. Press the halves together on a
   flat table, face down, so the front ends up perfectly flush.
4. Let it cure for a few minutes before you stand it up.

### 5. Add the labels

1. Cut one strip of whiteboard sheet per game (10 or 5) at **59.5 × 17.5 mm**. Making
   them slightly undersize keeps them from catching on the recess edges.
2. Peel the backing and press each strip into a recess.
3. Write the game names with a fine dry-erase marker.

### 6. Display it

Set the stand on a shelf and drop the bottom edge of the board into the slot. The
bottom border is 14 mm, so the stand's lip doesn't cover any pockets.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| Meeples are tight in the pockets | Increase `pocket_clear` from 0.3 to 0.35 or 0.4. |
| Meeples rattle in the pockets | Decrease `pocket_clear` to 0.2 or 0.25. |
| Magnets won't press in | Increase `magnet_fit` from 0.2 to 0.3. |
| Magnets fall out | Decrease `magnet_fit` to 0.1, or just glue them. |
| Puzzle knobs too tight or loose (10x10) | Change `joint_clear` (default 0.15 per side). |
| Pin holes are too tight for the filament (10x10) | Run a 2 mm drill bit through them by hand. |
| Board corners lift off the bed | Clean the sheet with dish soap and add a 3 mm brim. |
| Seam is visible on the front (10x10) | Glue face down on a flat surface. Fill any gap with a little filler or paint. |
| Meeples don't attract, they repel | A meeple magnet is flipped. Pop it out and use the [board-as-guide method](#3-install-the-meeple-magnets-using-the-board-as-a-guide). |

After you change a setting, rebuild the STLs (see below).

## Customizing the design

All the geometry comes from one [OpenSCAD](https://openscad.org) file,
[`tracker.scad`](tracker.scad). The two versions are saved as presets in
[`tracker.json`](tracker.json).

### Rebuild everything

From this folder, run:

```sh
./build.sh
```

This exports every STL into `stl/common`, `stl/10x10`, and `stl/5x5`, and renders both
preview images. Run it after any change to `tracker.scad`.

### Edit in OpenSCAD

1. Open `tracker.scad` in OpenSCAD.
2. Open the **Customizer** panel (Window > Customizer).
3. Choose the **10x10** or **5x5** preset from the drop-down at the top.
4. Change any slider, choose a `part`, then render (F6) and export (F7).

### Export one part from the command line

```sh
openscad -p tracker.json -P 5x5 -D 'part="board"' -o stl/5x5/board.stl tracker.scad
```

| `part` | Exports |
| --- | --- |
| `board` | Whole board in one piece. Only works if it fits the bed, as the 5x5 does. |
| `board_left`, `board_right` | Two halves, for boards too big to print in one piece, like the 10x10. |
| `stand` | Stand, `stand_len` long. |
| `meeple_plate` | One row's worth of meeples: `cols` of them, or `plate_count` if set. |
| `meeple`, `test_coupon` | Shared parts. |
| `preview` | Assembled view. Export as `.png`. |

When you render, the OpenSCAD console says whether the board fits the bed in one piece.
If it doesn't, it gives the width of each half.

### Make another size

Copy one of the presets in `tracker.json`, or set the values in the Customizer. For
example, a 7x7 board is `rows = 7`, `cols = 7`.

| Goal | Setting |
| --- | --- |
| Different grid | `rows`, `cols` |
| Stand length | `stand_len`. Make it about 60–70% of the board width. |
| Where a large board splits | `split_after_col`. Pick it so both halves are a similar width. |
| Bigger or smaller meeples | `meeple_size`, `meeple_t`, plus `pitch_x` and `pitch_y` |
| Wider name strips | `label_w` |
| Deeper or shallower name recess | `label_depth` |
| No magnets | `use_magnets = false` |
| Different magnet size, for example 5 × 3 mm | `magnet_d`, `magnet_h` |
| Steeper or shallower lean on the stand | `stand_tilt` |

> [!WARNING]
> A one-piece board must be no more than about **245 × 205 mm**. Anything bigger has to
> be split into halves, and each half (including the 8.5 mm knobs) must be no more than
> about 205 mm wide and 245 mm tall. As a guide, grids up to about 7 columns × 8 rows
> print in one piece.

#### Label recess depth

The recess is 1.0 mm deep. Pick a depth for your sheet:

| Sheet type | Typical thickness | Suggested `label_depth` |
| --- | --- | --- |
| Dry-erase vinyl sticker | 0.1–0.3 mm | 0.4–0.6 |
| Thin magnetic whiteboard sheet | 0.5–0.8 mm | 1.0 (default) |
| Thick whiteboard card | 1.0+ mm | 1.2–1.4 |

## Design reference

| Feature | Value |
| --- | --- |
| Grid pitch | 22 mm horizontal × 21 mm vertical |
| Borders | 10 mm left and right, 14 mm top and bottom |
| Pocket | Meeple outline + 0.3 mm per side, 3.0 mm deep |
| Magnet hole (board and meeple) | Ø 6.2 × 2.2 mm |
| Name recess | 60 × 18 × 1.0 mm, one per row |
| Meeple | 16 × 16 × 6 mm, 0.8 mm stepped rounding on top, 0.3 mm bottom chamfer |
| 10x10 seam | Between columns 4 and 5. 2 puzzle knobs (Ø 8 mm head, 4.5 mm neck, 0.15 mm clearance) in the top and bottom borders, plus 3 × Ø 2 mm filament pin holes |
| Stand | 7.6 mm slot, 12° lean, lip covers the bottom 10 mm. 180 mm long (10x10) or 140 mm (5x5) |

```text
boardgame-challenge-tracker/
├── README.md            this guide
├── tracker.scad         editable source
├── tracker.json         10x10 and 5x5 presets
├── build.sh             rebuilds all STLs and previews
├── stl/
│   ├── common/          test_coupon, meeple
│   ├── 10x10/           board_left, board_right, stand, meeple_plate_x10
│   └── 5x5/             board, stand, meeple_plate_x5
└── renders/             preview images
    └── pieces/          one image per part
```
