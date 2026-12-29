# Board game challenge tracker

[![OpenSCAD](https://img.shields.io/badge/OpenSCAD-parametric-F9D72C?logo=openscad&logoColor=black)](tracker.scad)
[![Printer](https://img.shields.io/badge/printer-Prusa%20MK4S-FA6831)](#configure-the-slicer)
[![Material](https://img.shields.io/badge/material-PLA-4CAF50)](#configure-the-slicer)
[![Supports](https://img.shields.io/badge/supports-none-brightgreen)](#configure-the-slicer)
[![Versions](https://img.shields.io/badge/versions-10x10%20%7C%205x5-blueviolet)](#board-game-challenge-tracker)
[![STL files](https://img.shields.io/badge/STL-ready%20to%20print-informational)](stl)
[![Magnets](https://img.shields.io/badge/magnets-6%20%C3%97%202%20mm-lightgrey)](#get-the-supplies)
[![Last commit](https://img.shields.io/github/last-commit/zapata131/boardgame-challenge-tracker)](https://github.com/zapata131/boardgame-challenge-tracker/commits/main)

This project is a 3D-printable display board for a board game challenge. You write the
game names on small whiteboard strips that sit in recesses on the board. You track each
play with a magnetic *meeple*, the small person-shaped piece used in many board games.
The La Matatena logo (or just the matatena, the jack symbol) and a number above each
column are
raised on the top border of the board, so you can print them in a second color. The logo
is also engraved on the front
of the stand.

The project has two versions, both sized for a Prusa MK4S printer (250 × 210 mm bed).
The following table compares them:

| | 10x10 | 5x5 |
| --- | --- | --- |
| Challenge | 10 games, 10 plays each | 5 games, 5 plays each |
| Board size | 306 × 238 × 7 mm | 196 × 133 × 7 mm |
| Board pieces | 2 halves, glued together | 1 piece |
| Meeples | 100 (10 colors × 10) | 25 (5 colors × 5) |
| Magnets | 200 | 50 |
| Approximate PLA for the board and stand | 265-325 g | 120-155 g |

<table>
<tr>
<td><img src="renders/preview.png" width="420" alt="The 10x10 board on its stand, with 10 name strips and colored meeples in the first columns."><br><b>10x10</b></td>
<td><img src="renders/preview_5x5.png" width="420" alt="The 5x5 board on its stand, with five name strips and colored meeples in most pockets."><br><b>5x5</b></td>
</tr>
</table>

Both versions use the same meeples, magnets, pocket size, label size, slicer settings,
and assembly steps. They differ only in the board, the stand length, and the extra
joining step for the 10x10 board.

## Contents

* [Files](#files)
* [Get the supplies](#get-the-supplies)
* [Print the parts](#print-the-parts)
* [Configure the slicer](#configure-the-slicer)
* [Assemble the board](#assemble-the-board)
* [Troubleshoot common problems](#troubleshoot-common-problems)
* [Customize the design](#customize-the-design)
* [Design reference](#design-reference)
* [Contribute](#contribute)

## Files

The ready-to-print STL files are in the `stl` folder, grouped by version. The filament
weights in the following tables are estimates from the model volume. PrusaSlicer shows
the exact weight and print time after you slice a part.

### Board variants

The boards that carry the top-left header come in six variants, from two choices:

* **Column numbers:** with raised numbers above the columns, or without them.
* **Header:** the full La Matatena logo, only the matatena (the jack symbol from the
  logo), or nothing. Both come from the original vector artwork. The matatena alone has
  bold, simple shapes, so it reads clearly even at a small size.
  fine details.

The header sits on `board_left` for the 10x10 version and on `board` for the 5x5
version. `board_right` has no header, so it comes only with and without numbers. Use the
same number option for both halves of the 10x10 board.

The following images show the three header options on the top border:

<table>
<tr>
<td><img src="renders/pieces/header_logo.png" width="280" alt="Top-left border of the board with the raised La Matatena logo, 11 mm tall, and the numbers 1 and 2."><br>Logo</td>
<td><img src="renders/pieces/header_icon.png" width="280" alt="Top-left border of the board with only the raised matatena jack symbol, 12 mm tall, flush with the left edge of the name labels, and the numbers 1 and 2."><br>Matatena only</td>
<td><img src="renders/pieces/header_none.png" width="280" alt="Top-left border of the board with no header, and the numbers 1 and 2."><br>No header</td>
</tr>
</table>

The file name tells you the variant. The following table lists the suffixes, which you
add to `board_left` or `board`:

| Header | With numbers | Without numbers |
| --- | --- | --- |
| Logo | `board_left.stl` | `board_left_no_numbers.stl` |
| Matatena only | `board_left_icon.stl` | `board_left_no_numbers_icon.stl` |
| None | `board_left_no_logo.stl` | `board_left_no_numbers_no_logo.stl` |

For example, the 5x5 board with only the matatena and no numbers is
`board_no_numbers_icon.stl`.
The stand always has the engraved logo.

The following images compare the 10x10 board with and without numbers:

<table>
<tr>
<td><img src="renders/preview.png" width="420" alt="The 10x10 board with raised numbers 1 to 10 above the columns."><br>With numbers</td>
<td><img src="renders/preview_no_numbers.png" width="420" alt="The 10x10 board with a plain top border above the columns, and the logo above the name column."><br>Without numbers</td>
</tr>
</table>

### Shared parts

Both versions use the parts in the `stl/common` folder:

| File | Part | Size (mm) | Approximate PLA |
| --- | --- | --- | --- |
| `test_coupon.stl` | Test piece with two pockets and part of a label recess | 72 × 26 × 7 | 10 g |
| `meeple.stl` | Single meeple, for spares or testing | 16 × 16 × 6 | 1 g |

### 10x10 version

The `stl/10x10` folder contains the following parts:

| File | Part | Size (mm) | Quantity | Approximate PLA |
| --- | --- | --- | --- | --- |
| `board_left*.stl` | Name labels and columns 1 to 4. Six variants: see [Board variants](#board-variants). | 238 × 171 × 7 | 1 | 110-130 g |
| `board_right.stl` | Columns 5 to 10, with column numbers | 238 × 142 × 7 | 1 | 95-115 g |
| `board_right_no_numbers.stl` | Columns 5 to 10, without column numbers | 238 × 142 × 7 | 1 | 95-115 g |
| `stand.stl` | Stand that holds the board at a 12° lean | 180 × 58 × 36 | 1 | 60-80 g |
| `meeple_plate_x10.stl` | 10 meeples | 96 × 36 × 6 | 10, one per color | 10 g each |

### 5x5 version

The `stl/5x5` folder contains the following parts:

| File | Part | Size (mm) | Quantity | Approximate PLA |
| --- | --- | --- | --- | --- |
| `board*.stl` | Whole board with five name labels and a 5 × 5 grid. Six variants: see [Board variants](#board-variants). | 196 × 133 × 7 | 1 | 70-90 g |
| `stand.stl` | Stand that holds the board at a 12° lean | 140 × 58 × 36 | 1 | 50-65 g |
| `meeple_plate_x5.stl` | 5 meeples | 96 × 16 × 6 | 5, one per color | 5 g each |

The following images show each part:

<table>
<tr>
<td><img src="renders/pieces/board_left.png" width="260" alt="Left half of the 10x10 board, with the raised logo above 10 label recesses, raised numbers 1 to 4 above four columns of meeple pockets, and two puzzle knobs on the right edge."><br><code>10x10/board_left</code></td>
<td><img src="renders/pieces/board_right.png" width="260" alt="Right half of the 10x10 board, with raised numbers 5 to 10 above six columns of meeple pockets and two knob sockets on the left edge."><br><code>10x10/board_right</code></td>
<td><img src="renders/pieces/board_5x5.png" width="260" alt="The one-piece 5x5 board, with the raised logo above five label recesses and raised numbers 1 to 5 above a five-by-five grid of meeple pockets."><br><code>5x5/board</code></td>
</tr>
<tr>
<td><img src="renders/pieces/meeple.png" width="260" alt="Top of a meeple, showing the stepped rounded edge."><br><code>meeple</code> (top)</td>
<td><img src="renders/pieces/meeple_back.png" width="260" alt="Bottom of a meeple, showing the round magnet hole."><br><code>meeple</code> (magnet side)</td>
<td><img src="renders/pieces/stand.png" width="260" alt="The stand: a long base with a front lip, an angled slot, a sloped back support, and the logo engraved on the front."><br><code>stand</code></td>
</tr>
<tr>
<td><img src="renders/pieces/logo_board.png" width="260" alt="Close-up of the top border of the board, with the raised La Matatena logo above the name column and raised numbers 1 to 3 above the first columns."><br>Logo and numbers on the board</td>
<td><img src="renders/pieces/logo_stand.png" width="260" alt="Close-up of the La Matatena logo engraved on the front face of the stand."><br>Logo on the stand</td>
<td><img src="renders/pieces/test_coupon.png" width="260" alt="The test coupon, with part of a label recess and two meeple pockets."><br><code>test_coupon</code></td>
</tr>
</table>

### Magnet options

You can install the magnets in one of two ways. The following table compares them:

| | Open holes | Embedded magnets |
| --- | --- | --- |
| How | Print the parts, and then glue a magnet into each open hole. | Pause the print partway, drop the magnets into hidden pockets, and resume. The printer seals them in. |
| Look | A round magnet visible in each pocket floor and under each meeple | Smooth pocket floors and meeple bases, with no visible magnets |
| Glue for magnets | Yes | No |
| Fixable later | Yes. You can pull out and flip a wrong magnet. | No. A flipped or missing magnet is sealed in. |
| Holding force | Stronger. The magnets almost touch. | A little weaker. About 1.2 mm of plastic sits between the magnets. |
| Files | `stl/<version>/` and `stl/common/` | `stl/<version>/embedded-magnets/` and `stl/common/embedded-magnets/` |

The embedded-magnet folders hold the same parts as the regular folders, with the same
file names: boards with and without numbers, the meeple plates, a single meeple, and
the test coupon. The stands have no magnets, so they exist only in the regular folders.
You can mix methods. For example, you can embed the board magnets and glue the meeple
magnets.

The following cutaway shows the embedded version. The magnet pockets are closed under
the pocket floor of the board and inside the base of the meeple:

<img src="renders/pieces/section_embedded.png" width="520" alt="Cutaway of the embedded-magnet test coupon and meeple. Each magnet pocket is a closed cavity under the pocket floor of the board and inside the base of the meeple.">

## Get the supplies

Besides filament, you need the following supplies:

| Item | 10x10 | 5x5 | Notes |
| --- | --- | --- | --- |
| Neodymium disc magnets, 6 × 2 mm | 200 | 50 | Half go in the board and half in the meeples. Buy a few spares. |
| Cyanoacrylate (CA) glue, gel type | 1 | 1 | Also called superglue. Holds the open-hole magnets and the 10x10 seam. |
| Plastic tweezers or a wooden skewer | 1 | 1 | Only for embedded magnets. Steel tweezers grab the magnets. |
| Whiteboard sheet, cut into 60 × 18 mm strips | 10 strips | 5 strips | Self-adhesive dry-erase vinyl or thin magnetic whiteboard sheet. For details, see [Choose the label recess depth](#choose-the-label-recess-depth). |
| PLA filament | 1 main color and 10 meeple colors | 1 main color and 5 meeple colors | Matte black for the board matches the reference photo. |

## Print the parts

Start with the test coupon. It prints in about 15 minutes and shows whether the board
fits your meeples, magnets, and label sheet before you start a long print. In the
following steps, use the `_no_numbers` board files instead if you want the board without
column numbers.

For embedded magnets, use the files with the same names from the `embedded-magnets`
folders, and add a pause to each print as described in
[Embed the magnets during the print](#embed-the-magnets-during-the-print).

To print the 10x10 version, print the parts in this order:

1.  Print `common/test_coupon.stl` and `common/meeple.stl`, and then
    [check the fit](#check-the-fit).
2.  Print `10x10/board_left.stl`. This is the longest print.
3.  Print `10x10/board_right.stl`.
4.  Print `10x10/stand.stl`.
5.  Print `10x10/meeple_plate_x10.stl` 10 times, once in each color.

To print the 5x5 version, print the parts in this order:

1.  Print `common/test_coupon.stl` and `common/meeple.stl`, and then
    [check the fit](#check-the-fit).
2.  Print `5x5/board.stl`.
3.  Print `5x5/stand.stl`.
4.  Print `5x5/meeple_plate_x5.stl` five times, once in each color.

> [!TIP]
> The 5x5 board and stand fit on the bed together. To print them in one job, load both
> files in PrusaSlicer and click **Arrange**, or press <kbd>A</kbd>.

## Configure the slicer

In PrusaSlicer, start from the **Original Prusa MK4S** printer profile and the
**Prusament PLA** or **Generic PLA** filament profile. Then change only the settings in
the following sections. The settings are the same for both versions.

### Boards and test coupon

The following table lists the settings for the boards and the test coupon:

| Setting | Value | Reason |
| --- | --- | --- |
| Print profile | **0.20mm STRUCTURAL**, or **0.20mm SPEED** for a faster print | The 1.0 mm label recess and the 3.0 mm pockets are exact multiples of the 0.2 mm layer height. |
| Orientation | As exported: front face up, flat back on the bed | The pockets and recesses open upward, so no supports are needed. |
| Perimeters | 3 | Makes stiff walls around each pocket. |
| Top solid layers | 5 | Makes a clean front face. |
| Infill | 15%, gyroid | Enough strength for a board that hangs or stands on a shelf. |
| Top fill pattern | Monotonic | Gives the front face an even sheen. |
| Supports | None | |
| Brim | None | PLA sticks well to a PEI print sheet. If the corners lift, add a 3 mm brim. |
| Ironing (optional) | On, **All top surfaces** | Smooths the label floors so the strips stick better. Adds noticeable print time. |

> [!TIP]
> For a contrasting floor in each empty pocket, like in the reference photo, see
> [Print the logo and numbers in a second color](#print-the-logo-and-numbers-in-a-second-color).

Before you print a board, wash the print sheet with warm water and dish soap. Large flat
parts are the most sensitive to fingerprints on the sheet. A textured sheet gives the
back of the board a textured finish, and a smooth sheet gives it a glossy finish.

### Print the logo and numbers in a second color

The logo and the column numbers are the only parts of the board that stand above the
face. The face is 7.0 mm high, and the logo and numbers add three 0.2 mm layers on top.
If you change filament after the face is done, the whole board prints in one color, and
the logo and numbers print in another color. For example, you can print a black board
with a white logo and white numbers.

A single-nozzle printer like the MK4S changes color with a pause: the printer stops,
you swap the filament, and the print continues. You don't need a multi-material unit.

To add the color change, follow these steps for each board file. For the 10x10 version,
do this for both `board_left.stl` and `board_right.stl`.

> [!NOTE]
> The color change works the same way on every board variant that has a raised header
> or raised numbers. A board with no header and no numbers, and
> `board_right_no_numbers.stl`, have no raised details, so they print entirely in the
> board color, with no color change.

1.  Load the filament for the board color in the printer.
2.  In PrusaSlicer, open the board file and apply the
    [board settings](#boards-and-test-coupon).
3.  Click **Slice now**. PrusaSlicer opens the **Preview** tab, with a vertical layer
    slider on the right side.
4.  Drag the top handle of the slider down to the layer at **7.20** mm. At this layer,
    the preview shows only the logo and numbers.
5.  Click the plus icon next to the handle to add a color change. The layers from 7.20 mm
    upward change color in the preview.
6.  Click **Export G-code**, and then start the print.
7.  When the printer reaches 7.20 mm, it pauses and asks you to change the filament.
    Follow the prompts on the printer screen to unload the board color and load the
    color for the logo and numbers.

The printer then finishes the last three layers in the new color. To reuse the color
change later, save the PrusaSlicer project as a 3MF file.

> [!NOTE]
> The board logo is the only raised logo. The stand logo is engraved, so it prints in the
> stand color. To make it stand out, fill the engraving with a paint marker.

To also give the pocket floors a contrasting color, add a second color change at
**4.20** mm, the first layer above the pocket floors. With both color changes, you
swap filament twice: for example, white pocket floors, a black face, and white logo and
numbers.

### Embed the magnets during the print

Skip this section if you use the open-hole files. For the embedded-magnet files, you
add a pause to the print. The printer stops right before it closes the magnet pockets,
you drop in the magnets, and the printer seals them under the next layers.

The following table lists the pause height for each file:

| File | Pause at | Magnets per print |
| --- | --- | --- |
| `embedded-magnets/board_left.stl` and `board_left_no_numbers.stl` | 3.60 mm | 40 |
| `embedded-magnets/board_right.stl` and `board_right_no_numbers.stl` | 3.60 mm | 60 |
| `embedded-magnets/board.stl` and `board_no_numbers.stl` (5x5) | 3.60 mm | 25 |
| `embedded-magnets/test_coupon.stl` | 3.60 mm | 2 |
| `embedded-magnets/meeple_plate_x10.stl` | 2.80 mm | 10 |
| `embedded-magnets/meeple_plate_x5.stl` | 2.80 mm | 5 |
| `embedded-magnets/meeple.stl` | 2.80 mm | 1 |

Before you start, prepare the following:

* Stack the magnets into one column. In a stack, the top face of every magnet is the
  same pole.
* Get plastic tweezers or a wooden skewer. Steel tweezers grab the magnets.
* Keep the magnet stack a hand's width away from the print, so that loose magnets don't
  jump into the wrong pocket.

To add the pause and insert the magnets, follow these steps:

1.  In PrusaSlicer, open the file, apply the settings for the part, and click
    **Slice now**.
2.  In the **Preview** tab, drag the top handle of the vertical layer slider to the pause
    height in the preceding table. At this height, the preview shows the open magnet
    pockets with no layer over them yet.
3.  Right-click the plus icon next to the handle, and then click
    **Add pause print (M601)**. If PrusaSlicer asks for a message, enter a reminder such
    as `Insert magnets`.
4.  If you also want a [second color](#print-the-logo-and-numbers-in-a-second-color),
    add the color change at 7.20 mm. One print can have both the pause and the color
    change.
5.  Click **Export G-code**, and then start the print.
6.  When the printer pauses, it moves the print head out of the way. Slide the top
    magnet off the stack, keep it the same way up, and drop it into a magnet pocket.
    Repeat for every pocket.
7.  Check that every pocket has a magnet, all sitting flat. A missing magnet can't be
    added after the pocket is sealed.
8.  On the printer screen, choose **Resume**. The printer closes the pockets and
    finishes the part.

Place every magnet, in the board and in the meeples, with the same face up as it comes
off the stack. The meeples print upside down compared to how they sit on the board, so
this rule makes each meeple magnet face its board magnet with the opposite pole, and
they attract.

> [!TIP]
> The steel print sheet pulls the magnets down and holds them flat in their pockets
> while the printer covers them, so you don't need glue.

### Stand

The following table lists the settings for the stand:

| Setting | Value |
| --- | --- |
| Print profile | **0.20mm SPEED** |
| Orientation | As exported: lying on its long flat base, with the slot facing up |
| Perimeters | 3 |
| Infill | 15%, gyroid |
| Supports | None. The slot walls lean only 12°. |

### Meeples

The following table lists the settings for the meeples:

| Setting | Value | Reason |
| --- | --- | --- |
| Print profile | **0.20mm STRUCTURAL** | The rounded top edge is made of 0.2 mm steps, so each step matches one layer. |
| Orientation | As exported: magnet hole facing down | The hole opens onto the bed, so there's nothing to bridge. |
| Perimeters | 3 | Makes the meeples almost solid, so they feel heavier. |
| Infill | 20% | |
| Elephant foot compensation | Profile default | Corrects the slight bulge of the first layers. The meeples also have a 0.3 mm bottom chamfer. |
| Supports | None | |

Print one plate for each color. To print more meeples at once, right-click the plate in
PrusaSlicer and click **Add instance**. All meeples in a single print come out in the
same color.

## Assemble the board

The assembly steps are the same for both versions, except that
[Join the two halves](#join-the-two-halves-10x10-only) applies only to the 10x10 version.
If you embedded the magnets during the print, skip the two sections about installing
magnets.

### Check the fit

Use the test coupon and one meeple to confirm the following:

* [ ] A meeple drops into a pocket by hand and lifts out easily.
* [ ] For open holes: a magnet presses into the magnet hole with firm thumb pressure, or
      slips in with a little play if you plan to glue it.
* [ ] For embedded magnets: a meeple with an embedded magnet snaps into a pocket of the
      embedded test coupon and stays put when you turn the coupon upside down.
* [ ] A piece of your whiteboard sheet sits in the label recess at the depth that you
      want.

If any of these checks fail, see
[Troubleshoot common problems](#troubleshoot-common-problems).

### Install the board magnets

This section applies only to the open-hole files.

Every board magnet must have the same pole facing out. If a magnet is flipped, that
pocket pushes meeples away instead of holding them.

1.  Stack all the magnets into one column. In a stack, the top face of every magnet is
    the same pole.
2.  Put a small drop of CA glue in a pocket's magnet hole.
3.  Slide the top magnet off the stack sideways. Keep it the same way up, and press it
    into the hole.
4.  Repeat steps 2 and 3 for every pocket: 100 on the 10x10 board or 25 on the 5x5
    board. Always take the next magnet from the top of the stack, and don't flip it.

### Install the meeple magnets

This section applies only to the open-hole files.

With this method, the board magnets hold each meeple magnet the right way up while the
glue sets.

1.  Place a loose magnet on top of an installed board magnet. The loose magnet snaps
    into place facing the right way.
2.  Put a drop of CA glue in a meeple's magnet hole.
3.  Lower the meeple, magnet hole down, onto the loose magnet in the pocket.
4.  Press the meeple down, wait about 30 seconds, and then lift it straight out. The
    magnet comes out glued inside the meeple.
5.  Wipe away any excess glue before it reaches the board. A thin layer of petroleum
    jelly on the pocket floor keeps excess glue from bonding the meeple to the board.

### Join the two halves (10x10 only)

The 5x5 board is a single piece, so skip this section for the 5x5 version.

The halves join like jigsaw puzzle pieces. The knobs on `board_left` are wider at the
tip than at the neck, so the right half goes on from above: you lower its sockets onto
the knobs. The halves can't slide together sideways.

Glue the halves face up. Both halves are the same thickness, so when their flat backs
rest on a flat table, the front faces line up flush. Don't glue them face down: the raised
logo and numbers would tilt the board.

1.  Place `board_left` face up on a flat table, such as a glass table or the printer's
    steel sheet.
2.  Without glue, lower `board_right` onto it so that its sockets drop over the knobs.
    Check that the seam closes and that the faces are flush. If a knob is tight, sand it
    lightly and try again.
3.  Lift `board_right` off. Apply CA gel along the seam edge of `board_left` and around
    the knobs.
4.  Lower `board_right` back onto the knobs. Push the halves together to close the seam,
    and press both halves down against the table so that the faces stay flush.
5.  Wait a few minutes for the glue to cure before you stand the board up.

### Add the labels

1.  Cut one whiteboard strip for each game, at 59.5 × 17.5 mm. Strips that are slightly
    smaller than the recess don't catch on its edges.
2.  Peel off the backing and press each strip into a recess.
3.  Write the game names with a fine-tip dry-erase marker.

### Display the board

Place the stand on a shelf, and then set the bottom edge of the board into the slot. The
bottom border of the board is 14 mm tall, so the stand's front lip doesn't cover any
pockets.

## Troubleshoot common problems

The following table lists common problems and how to fix them. Most fixes change a
parameter in the `tracker.scad` file. After you change a parameter,
[rebuild all files](#rebuild-all-files).

| Problem | Fix |
| --- | --- |
| Meeples are tight in the pockets | Increase `pocket_clear` from 0.3 to 0.35 or 0.4. |
| Meeples rattle in the pockets | Decrease `pocket_clear` to 0.2 or 0.25. |
| Magnets don't press in | Increase `magnet_fit` from 0.2 to 0.3. |
| Magnets fall out | Decrease `magnet_fit` to 0.1, or glue the magnets. |
| Puzzle knobs are too tight or too loose (10x10) | Change `joint_clear`. The default is 0.15 mm on each side. |
| Board corners lift off the bed | Wash the print sheet with dish soap and add a 3 mm brim. |
| The seam is visible on the front (10x10) | Glue the halves face up on a flat surface, pressing both down so that the faces stay flush. Fill any gap with filler or paint. |
| A meeple repels the board instead of sticking | The meeple's magnet is flipped. For open holes, remove it and reinstall it as described in [Install the meeple magnets](#install-the-meeple-magnets). For embedded magnets, reprint that meeple. |
| An embedded magnet tilts or lifts before the printer covers it | Pause again if needed, and press it flat with the skewer. A tiny dot of glue under the magnet also holds it. |
| Meeples with embedded magnets hold too weakly | Reduce `board_cover` to 0.4 and `meeple_floor` to 0.2 for thinner skins, or use 6 × 3 mm magnets and set `magnet_h = 3`. |

## Customize the design

All the geometry comes from one [OpenSCAD](https://openscad.org) file, `tracker.scad`.
The `tracker.json` file stores the 10x10 and 5x5 versions as presets.

### Rebuild all files

To export every STL file into the `stl/common`, `stl/10x10`, and `stl/5x5` folders and
render both preview images, run the build script from the project folder:

```shell
$ ./build.sh
```

Run the script after every change to the `tracker.scad` file.

### Edit in OpenSCAD

1.  Open the `tracker.scad` file in OpenSCAD.
2.  Click **Window** > **Customizer**.
3.  In the **Customizer** panel, select the **10x10** or **5x5** preset from the list at
    the top.
4.  Change any parameter and choose a `part`.
5.  To render the part, press <kbd>F6</kbd>. To export it, press <kbd>F7</kbd>.

### Export one part from the command line

To export a single part, run `openscad` with a preset and a part name. For example, the
following command exports the 5x5 board:

```shell
$ openscad -p tracker.json -P 5x5 -D 'part="board"' -o stl/5x5/board.stl tracker.scad
```

The following table lists the values for `part`:

| Value | Output |
| --- | --- |
| `board` | Whole board in one piece. Works only if the board fits the bed, like the 5x5. |
| `board_left`, `board_right` | Two halves, for boards too big for the bed, like the 10x10. |
| `stand` | Stand, `stand_len` millimeters long. |
| `meeple_plate` | One row of meeples: as many as `cols`, or `plate_count` if you set it. |
| `meeple`, `test_coupon` | Shared parts. |
| `preview` | Assembled view. Export it as a PNG file. |

When you render, the OpenSCAD console reports whether the board fits the bed in one
piece. If it doesn't fit, the console reports the width of each half.

### Make another size

To make another size, copy one of the presets in the `tracker.json` file, or change the
values in the **Customizer** panel. For example, a 7x7 board uses `rows = 7` and
`cols = 7`. The following table lists the parameters for common changes:

| Change | Parameter |
| --- | --- |
| Grid size | `rows`, `cols` |
| Stand length | `stand_len`. Use about 60 to 70 percent of the board width. |
| Split position for a large board | `split_after_col`. Choose a column that makes both halves a similar width. |
| Meeple size | `meeple_size`, `meeple_t`, `pitch_x`, `pitch_y` |
| Name strip width | `label_w` |
| Name recess depth | `label_depth` |
| No magnets | `use_magnets = false` |
| Open holes or embedded magnets | `magnet_mode`: `open` or `embedded`. The OpenSCAD console reports the pause heights for embedded magnets. |
| Plastic over embedded magnets | `board_cover` (default 0.6 mm) and `meeple_floor` (default 0.4 mm). Keep them multiples of `layer_h`. |
| Magnet size, for example 5 × 3 mm | `magnet_d`, `magnet_h` |
| Stand angle | `stand_tilt` |
| Board header | `board_header`: `logo`, `icon` (the matatena only), `text`, or `none` |
| Board logo size | `board_logo_h` (default 11 mm). The width follows from `logo_aspect`. |
| Board matatena size | `board_icon_h` (default 12 mm) |
| Board matatena position | `icon_align`: `left` (default, flush with the left edge of the name labels) or `center` (centered over them) |
| Board text, its width, and its font | `board_text` (default `LA MATATENA`), `board_text_w` (default 68 mm), `board_text_font`. Used only when `board_header` is `text`. The height follows from the text and the width. |
| Board logo position | `board_logo_pos`: `labels` (above the name column) or `right` (above the last columns). The `right` position overlaps the column numbers, so also set `col_numbers = false`. |
| Stand logo on or off, and its size | `stand_logo`, `stand_logo_h` |
| A different logo | Save it as an SVG file in the `assets` folder. Set `logo_file` to its path and `logo_aspect` to its width divided by its height. |
| Column numbers on or off | `col_numbers` |
| Column number size and font | `number_size`, `number_font`. The default font, Liberation Sans Bold, comes with OpenSCAD. |

> [!WARNING]
> A one-piece board can be at most about 245 × 205 mm. A larger board must be split into
> halves, and each half, including the 7 mm knobs, can be at most about 205 mm wide and
> 245 mm tall. Grids up to 7 columns by 8 rows print in one piece.

#### Choose the label recess depth

The label recess is 1.0 mm deep by default. The following table suggests a depth for
each type of sheet:

| Sheet type | Typical thickness | Suggested `label_depth` |
| --- | --- | --- |
| Dry-erase vinyl sticker | 0.1-0.3 mm | 0.4-0.6 |
| Thin magnetic whiteboard sheet | 0.5-0.8 mm | 1.0 (default) |
| Thick whiteboard card | 1.0 mm or more | 1.2-1.4 |

## Design reference

The following table lists the key dimensions of the design:

| Feature | Value |
| --- | --- |
| Grid pitch | 22 mm horizontal, 21 mm vertical |
| Borders | 10 mm left and right, 14 mm top and bottom |
| Pocket | Meeple outline plus 0.3 mm on each side, 3.0 mm deep |
| Magnet hole, board and meeple | 6.2 mm diameter, 2.2 mm deep |
| Embedded magnet pocket | 6.3 mm diameter, 2.2 mm tall. In the board, from 1.2 to 3.4 mm, under a 0.6 mm skin. In the meeple, from 0.4 to 2.6 mm, over a 0.4 mm skin. |
| Name recess | 60 × 18 × 1.0 mm, one for each row |
| Meeple | 16 × 16 × 6 mm, with a 0.8 mm stepped rounding on top and a 0.3 mm bottom chamfer |
| 10x10 seam | Between columns 4 and 5. Two puzzle knobs in the top and bottom borders (7 mm head, 4 mm neck, 0.15 mm clearance). The halves join from above, like jigsaw pieces, and are glued face up. |
| Stand | 7.6 mm slot, 12° lean, front lip covers the bottom 10 mm of the board. 180 mm long for the 10x10 and 140 mm long for the 5x5. |
| Board logo | 11 mm tall and 71 mm wide, raised 0.6 mm, centered in the top border above the name column |
| Board matatena | The jack symbol from the logo, 12 mm tall and 12 mm wide, raised 0.6 mm, in the top border, flush with the left edge of the name labels |
| Column numbers | Liberation Sans Bold, about 5 mm tall, raised 0.6 mm, centered above each column in the top border |
| Stand logo | 7 mm tall and 45 mm wide, engraved 0.6 mm deep, centered on the front face |

The project folder has the following structure:

```none
boardgame-challenge-tracker/
├── README.md            Project guide
├── CONTRIBUTING.md      Branching and merge workflow
├── tracker.scad         Editable OpenSCAD source
├── tracker.json         10x10 and 5x5 presets
├── assets/              Vector SVGs of the La Matatena logo and the matatena symbol
├── build.sh             Script that rebuilds all STL files and previews
├── stl/
│   ├── common/          test_coupon, meeple
│   │   └── embedded-magnets/  Same parts, with sealed magnet pockets
│   ├── 10x10/           board_left, board_right (with and without numbers), stand, meeple_plate_x10
│   │   └── embedded-magnets/  Boards and meeple plate, with sealed magnet pockets
│   └── 5x5/             board (with and without numbers), stand, meeple_plate_x5
│       └── embedded-magnets/  Boards and meeple plate, with sealed magnet pockets
└── renders/             Preview images
    └── pieces/          One image for each part
```

## Contribute

Every change goes through a branch and a pull request before it reaches `main`. For
branch names, build steps, and the merge checklist, see the
[contributing guide](CONTRIBUTING.md).
