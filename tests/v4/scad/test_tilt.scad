include <../../../release/lib/boardgame_insert_toolkit_lib.4.scad>;

// Each 30 x 20 mm floor starts at Z=4. The first rises 17.321 mm.
// The other two exercise a reversed direction and a compound slope.
angles = [[30,0], [0,-30], [10,-15]];
function floor_case(a) = [BOX_FEATURE,
  [FTR_COMPARTMENT_SIZE_XYZ, [30,20,20]], [FTR_TILT_XY,a]];
for (a = angles) assert(__floor_tilt_error(floor_case(a), a) == "");
for (a = [[45,0], [30,30], [90,0], [0,-90], [5], "bad"])
  assert(__floor_tilt_error(floor_case(a), a) != "");
Make([
  [G_PRINT_TYPES, BOX],
  for (a = angles)
    [OBJECT_BOX, [NAME,str("tilt ",a)], [BOX_SIZE_XYZ,[34,24,24]],
      [BOX_NO_LID_B,true], [CHAMFER_N,0], floor_case(a)]
]);
