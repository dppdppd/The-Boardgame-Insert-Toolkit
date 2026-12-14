include <../../../release/lib/boardgame_insert_toolkit_lib.4.scad>;

// The high-end chamfer and center engraving should share a single shell.
// The nominal slope climbs 51.96 mm over a 90 mm run.
Make([
  [G_PRINT_TYPES, BOX],
  [OBJECT_BOX, [BOX_NO_LID_B,true], [BOX_SIZE_XYZ,[69,94,62]],
    [BOX_FEATURE,
      [FTR_COMPARTMENT_SIZE_XYZ,[65,90,60]],
      [FTR_TILT_XY,[0,30]],
      [LABEL,[LBL_PLACEMENT,CENTER],[LBL_TEXT,"A"],[LBL_SIZE,6]]]]
]);
