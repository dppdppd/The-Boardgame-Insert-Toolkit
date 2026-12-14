// Five exports with a common origin. Use -D 'part="stripes"' etc. to inspect
// one STL. The default shows all five parts separately in the order below.
include <../../../release/lib/boardgame_insert_toolkit_lib.4.scad>;

part = "explode";
groups = ["rim", "mesh", "border", "stripes", "text"];
data = [
  [G_PRINT_TYPES, LID],
  [OBJECT_BOX,
    [NAME, "five material lid"],
    [BOX_SIZE_XYZ, [30, 24, 10]],
    [BOX_LID,
      [LID_TYPE, LID_SLIDING],
      [PRINT_GROUP, "body"],
      [LID_FRAME_PRINT_GROUP, "rim"],
      [LID_PATTERN_PRINT_GROUP, "mesh"],
      [LID_LABEL_FRAME_PRINT_GROUP, "border"],
      [LID_STRIPE_PRINT_GROUP, "stripes"],
      // Make both the border and diagonal ribs easy to distinguish.
      [LID_LABELS_BORDER_THICKNESS, 0.8],
      [LID_STRIPE_WIDTH, 0.8],
      [LABEL,
        [PRINT_GROUP, "text"],
        [LBL_TEXT, "F"],
        [LBL_SIZE, 6],
        [LBL_FONT, "Liberation Sans"]
      ]
    ]
  ]
];
if (part == "explode")
  for (i = [0:len(groups)-1])
    translate([34*i, 0, 0]) Make(data, print_groups = groups[i]);
else
  Make(data, print_groups = part);
