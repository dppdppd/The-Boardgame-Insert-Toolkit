// Exercise the shipped example directly. One flat-to-flat pitch separates
// adjacent centers. A shared top plane leaves three different floor levels.
include <../../../release/my_designs/example_hex_tiles.scad>;

assert(abs(width * cos(30) - pitch) < 0.000001);
assert([for (d = depths) height - d] == [2, 4, 6]);
assert(height - max(depths) - engraving == 1.5);
