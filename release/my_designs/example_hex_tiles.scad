// Stepped map-tile tray. All dimensions are illustrative millimetres.
// Measure opposite flat edges of a tile, then add clearance on both sides.
include <../lib/boardgame_insert_toolkit_lib.4.18.1.scad>;

tile_flats = 31.5;
edge_clearance = 0.25;
tile_thickness = 2;
headroom = 0.5;
wall = 2;
engraving = 0.5;

// Front to back, each pair gives the printed guide number and stack count.
// A long tile can bridge adjacent cells once the lower layers are filled.
cells = [["1", 3], ["2", 2], ["3", 1]];
pitch = tile_flats + 2 * edge_clearance;
width = pitch / cos(30);
depths = [for (cell = cells) cell[1] * tile_thickness + headroom];
height = wall + max(depths);
assert(len(cells) > 0 && min(depths) > headroom && wall > engraving);

data = [
  [G_WALL_THICKNESS, wall],
  [OBJECT_BOX,
    [NAME, "Stepped map tiles"],
    [BOX_SIZE_XYZ, [width + 2 * wall, len(cells) * pitch + 2 * wall, height]],
    [BOX_NO_LID_B, true],
    for (i = [0:len(cells)-1])
      [BOX_FEATURE,
        // Vertical HEX2 has flats along X. One pitch in Y shares a flat.
        [FTR_SHAPE, HEX2], [FTR_SHAPE_VERTICAL_B, true],
        [FTR_COMPARTMENT_SIZE_XYZ, [width, pitch, depths[i]]],
        [POSITION_XY, [0, i * pitch]],
        [CHAMFER_N, 0],
        [LABEL, [LBL_PLACEMENT, CENTER], [LBL_TEXT, cells[i][0]],
          [LBL_SIZE, 6], [LBL_DEPTH, engraving]]
      ]
  ]
];
Make(data);
