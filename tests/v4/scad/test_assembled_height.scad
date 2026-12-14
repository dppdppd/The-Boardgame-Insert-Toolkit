include <../../../release/lib/boardgame_insert_toolkit_lib.4.scad>;

// Issue 101. The sliding rails on a 40 mm body with a 4 mm lid reach 44 mm.
body = [OBJECT_BOX, [BOX_SIZE_XYZ, [48,40,40]], [CHAMFER_N,0],
  [BOX_FEATURE, [FTR_COMPARTMENT_SIZE_XYZ, [44,36,38]]]];
tray = concat(body, [[BOX_LID, [LID_TYPE,LID_SLIDING], [LID_SOLID_B,true]]]);
data = [[G_LID_THICKNESS,4], [G_PRINT_TYPES,BOX], tray];
assert(BoxAssembledHeight(tray, data) == 44);
assert(BoxAssembledHeight(body) == 42);
assert(BoxAssembledHeight(concat(body, [[BOX_WALL_THICKNESS,3]])) == 43);
assert(BoxAssembledHeight(concat(body, [[BOX_LID,[ENABLED_B,false]]])) == 40);
assert(BoxAssembledHeight(concat(body, [[BOX_LID,[LID_TYPE,LID_INSET]]]), data) == 46);
assert(BoxAssembledHeight(concat(body, [[BOX_LID,[LID_INSET_B,true],[LID_HEIGHT,3]]])) == 45);
assert(BoxAssembledHeight(concat(body, [[BOX_NO_LID_B,true],[BOX_STACKABLE_B,true]])) == 44);
// Auto-sized body has one floor under the 12 mm compartment and a cap above.
assert(BoxAssembledHeight([OBJECT_BOX,[BOX_FEATURE,[FTR_COMPARTMENT_SIZE_XYZ,[30,30,12]]]],
  [[G_WALL_THICKNESS,3]]) == 18);
Make(data);
