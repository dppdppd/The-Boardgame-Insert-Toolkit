# BIT issue fixes

Starting from 65bccb0, each change used OpenSCAD 2021.01 with `tests/run_tests.sh <fixture>` for the STL and seven views, `tests/run_tests.sh --csg-only` for all fixtures and the standard pre-commit comparison against HEAD. The four fixtures are test_assembled_height, test_lid_detail_print_groups, test_cutout_bottom_pattern and test_lid_sliding_magnets. The final compile run passed all 103 fixtures with warnings on 28 existing cases. None of the new fixtures produced warnings.

For the measurements below, export the ASCII STL with `openscad -o model.stl fixture.scad`. Sum the signed tetrahedron volumes using each oriented triangle and the origin. These checks measure digital geometry only.

[Session](/home/coder/.codex/sessions/2026/12/13/rollout-2026-12-13T16-07-53-01a271e0-8f21-72c0-8089-1a1118987b7f.jsonl) covers the priority list and requested commit boundaries.

Height helper and closed-height table committed in 5e927fb. Sliding body STL measured 44 mm from Z 40 mm and T 4 mm. All 99 previous CSG fixtures unchanged.

Multicolor exports committed in d548cb0. OpenSCAD 2021.01 exported test_lid_detail_print_groups.scad with part set to rim, mesh, border, stripes and text individually. Signed triangle volumes totalled 554.028 cubic mm, matching part=[] to 0.001 cubic mm. All 100 previous CSG fixtures unchanged.

Floor grids committed in 8315d6a. Removing both FTR_CUTOUT_BOTTOM entries from test_cutout_bottom_pattern.scad gave a 14212.509 cubic mm control. The fixture measured 11764.513 cubic mm, within 0.004 cubic mm of removing 17 square openings of side 6 mm through 4 mm. All 101 previous CSG fixtures unchanged.

The #100 section fixture shows two pairs for each opening side. With the README sliding magnet example, changing LID_MAGNET_POSITIONS from 0 to [15, 45] reduced total volume from 57052.904 to 56962.792 cubic mm. The 90.112 cubic mm difference matches four enclosed 3.2 × 3.2 × 2.2 mm pockets. The example uses zero compartment chamfer because a default chamfer left a tiny additional shell near Z 20 mm in both controls. The example produced two exterior shells plus four internal cavities with pockets enabled. Nearby labels and feature cutouts require manual clearance checks. No physical fit, magnetic retention or multicolor print was tested.
