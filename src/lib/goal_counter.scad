module goal_counter_disc(
    diameter = 42,
    height = 4,
    rim_height = 1.2,
    rim_thickness = 2.0,
    center_hole_diameter = 8,
    marker_count = 12,
    marker_diameter = 3,
    marker_depth = 0.8
) {
    marker_radius = (diameter / 2) - rim_thickness - marker_diameter;

    difference() {
        union() {
            cylinder(h = height - rim_height, d = diameter);
            translate([0, 0, height - rim_height]) {
                cylinder(h = rim_height, d = diameter - (rim_thickness * 2));
            }
        }

        if (center_hole_diameter > 0) {
            translate([0, 0, -0.1]) {
                cylinder(h = height + 0.2, d = center_hole_diameter);
            }
        }

        if (marker_count > 0) {
            for (index = [0 : marker_count - 1]) {
                angle = (360 / marker_count) * index;

                translate([
                    cos(angle) * marker_radius,
                    sin(angle) * marker_radius,
                    height - marker_depth
                ]) {
                    cylinder(h = marker_depth + 0.2, d = marker_diameter);
                }
            }
        }
    }
}