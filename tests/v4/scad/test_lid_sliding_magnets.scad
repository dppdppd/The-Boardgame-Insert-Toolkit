// A horizontal section through closed pairs reveals sealed pockets. The two
// asymmetric centers exercise the panel flip. The second row uses auto spacing.
include <../../../release/lib/boardgame_insert_toolkit_lib.4.scad>;

module MagnetSection(side, positions)
{
  wall = 6.5;
  tolerance = 0.15;
  lid_height = 8;
  box_xyz = [60, 48, 20];
  cover = 0.4;
  diameter = 3.2;
  rail = wall/2;
  side_gap = rail + 2*tolerance;
  stop_gap = rail + tolerance;
  x_slide = side == LEFT || side == RIGHT;
  x_offset = x_slide ? (side == LEFT ? 0 : stop_gap) : side_gap;
  y_offset = x_slide ? side_gap : (side == FRONT ? 0 : stop_gap);
  section_z = box_xyz[k_z] + tolerance + cover + diameter/2;

  function specimen(target) = [
    [G_PRINT_TYPES, target], [G_TOLERANCE, tolerance],
    [G_LID_THICKNESS, lid_height], [G_DETENT_THICKNESS, 0],
    [OBJECT_BOX, [NAME, str("magnet ", side)], [BOX_SIZE_XYZ, box_xyz],
      [BOX_WALL_THICKNESS, wall],
      [BOX_FEATURE, [FTR_COMPARTMENT_SIZE_XYZ, box_xyz - [2*wall, 2*wall, wall]]],
      [BOX_LID, [LID_TYPE, LID_SLIDING], [LID_SLIDE_SIDE, side],
        [LID_SOLID_B, true], [LID_MAGNET_POSITIONS, positions],
        [LID_MAGNET_SIZE_DT, [diameter, 2.2]], [LID_MAGNET_COVER, cover]]]
  ];

  intersection() {
    union() {
      Make(specimen(BOX));
      translate([x_offset, y_offset - box_xyz[k_y] - DISTANCE_BETWEEN_PARTS, box_xyz[k_z] + tolerance])
        Make(specimen(LID));
    }
    translate([-1, -1, section_z - 0.5]) cube([box_xyz[k_x]+2, box_xyz[k_y]+2, 1]);
  }
}

MagnetSection(FRONT, [11, 25]);
translate([65, 0, 0]) MagnetSection(BACK, [11, 25]);
translate([0, 53, 0]) MagnetSection(LEFT, 2);
translate([65, 53, 0]) MagnetSection(RIGHT, 2);
