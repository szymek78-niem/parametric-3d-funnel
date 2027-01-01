OpenSCAD
// Parametric 3D Funnel Generator
// Units: millimeters

top_diameter = 80;      // Wide opening inner diameter
bottom_diameter = 15;   // Spout outer diameter
cone_height = 50;       // Height of the cone section
spout_height = 25;      // Height of the bottom spout
wall_thickness = 2.0;   // Wall thickness
resolution = 100;       // Smoothness ($fn)

$fn = resolution;

module funnel() {
    difference() {
        // Outer shell
        union() {
            // Spout
            cylinder(h = spout_height, d = bottom_diameter);
            // Cone
            translate([0, 0, spout_height])
                cylinder(h = cone_height, d1 = bottom_diameter, d2 = top_diameter + wall_thickness * 2);
        }
        // Inner cutout
        union() {
            // Spout inner hole
            translate([0, 0, -0.1])
                cylinder(h = spout_height + 0.2, d = bottom_diameter - wall_thickness * 2);
            // Cone inner hole
            translate([0, 0, spout_height])
                cylinder(h = cone_height + 0.2, d1 = bottom_diameter - wall_thickness * 2, d2 = top_diameter);
        }
    }
}

funnel();
