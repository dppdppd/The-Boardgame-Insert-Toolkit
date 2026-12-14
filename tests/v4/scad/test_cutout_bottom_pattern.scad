// One 34 x 26 mm compartment per box. Four 6 mm squares across and three down
// leave 2 mm borders. The rotated grid uses the same web and minimum border.
include <../../../release/lib/boardgame_insert_toolkit_lib.4.scad>;

data = [
    [ G_PRINT_TYPES, BOX ],
    for ( angle = [0, 45] )
        [ OBJECT_BOX,
            [ NAME, str("pattern ", angle) ],
            [ BOX_SIZE_XYZ, [38, 30, 14] ],
            [ BOX_NO_LID_B, true ],
            [ BOX_FEATURE,
                [ FTR_COMPARTMENT_SIZE_XYZ, [34, 26, 10] ],
                [ FTR_CUTOUT_BOTTOM_B, true ],
                [ FTR_CUTOUT_BOTTOM_PATTERN, [6, 2, 2, angle] ],
            ],
        ],
];
Make(data);
