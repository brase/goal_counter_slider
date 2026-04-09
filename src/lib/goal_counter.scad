module rounded_rectangle_prism(length, width, height, radius) {
    corner_radius = min(radius, min(length / 2, width / 2));

    linear_extrude(height = height) {
        hull() {
            for (x_direction = [-1, 1]) {
                for (y_direction = [-1, 1]) {
                    translate([
                        x_direction * ((length / 2) - corner_radius),
                        y_direction * ((width / 2) - corner_radius)
                    ]) {
                        circle(r = corner_radius);
                    }
                }
            }
        }
    }
}

module rounded_slider_shell(
    length,
    width,
    height,
    side_radius,
    top_radius,
    top_steps = 6
) {
    effective_side_radius = min(side_radius, min(length / 2, width / 2));
    effective_top_radius = min(top_radius, height);
    straight_height = max(0.01, height - effective_top_radius);

    rounded_rectangle_prism(
        length = length,
        width = width,
        height = straight_height,
        radius = effective_side_radius
    );

    if (effective_top_radius > 0) {
        for (step = [0 : top_steps - 1]) {
            height_start = (effective_top_radius / top_steps) * step;
            height_end = (effective_top_radius / top_steps) * (step + 1);
            inset_start = effective_top_radius - sqrt(max(0, (effective_top_radius * effective_top_radius) - (height_start * height_start)));
            inset_end = effective_top_radius - sqrt(max(0, (effective_top_radius * effective_top_radius) - (height_end * height_end)));

            hull() {
                translate([0, 0, straight_height + height_start]) {
                    rounded_rectangle_prism(
                        length = max(0.1, length - (inset_start * 2)),
                        width = max(0.1, width - (inset_start * 2)),
                        height = 0.01,
                        radius = max(0.01, effective_side_radius - inset_start)
                    );
                }

                translate([0, 0, straight_height + height_end]) {
                    rounded_rectangle_prism(
                        length = max(0.1, length - (inset_end * 2)),
                        width = max(0.1, width - (inset_end * 2)),
                        height = 0.01,
                        radius = max(0.01, effective_side_radius - inset_end)
                    );
                }
            }
        }
    }
}

module goal_counter_slider(
    profile_width = 25,
    profile_height = 15,
    fit_clearance_total = 1,
    height_clearance_total = 0,
    slider_length = 49,
    slider_width = 30,
    top_thickness = 2.4,
    retaining_lip_height = 1.4,
    lower_rail_width = 3,
    window_length = 28,
    window_width = 16,
    window_corner_radius = 1.2,
    outer_side_radius = 1.2,
    outer_top_radius = 1.0,
    top_rail_width = 1,
    number_relief_depth = 0.5
) {
    inner_width = profile_width + fit_clearance_total;
    inner_height = profile_height + height_clearance_total;
    outer_width = max(slider_width, inner_width + 2);
    outer_height = retaining_lip_height + inner_height + top_thickness;
    lower_opening_width = min(inner_width, max(1, outer_width - (lower_rail_width * 2)));
    relief_width = max(1, inner_width - (top_rail_width * 2));
    relief_length = slider_length;
    cavity_top_z = retaining_lip_height + inner_height;

    difference() {
        rounded_slider_shell(
            length = slider_length,
            width = outer_width,
            height = outer_height,
            side_radius = outer_side_radius,
            top_radius = outer_top_radius
        );

        translate([-(slider_length + 0.2) / 2, -inner_width / 2, retaining_lip_height]) {
            cube([slider_length + 0.2, inner_width, inner_height]);
        }

        translate([-(slider_length + 0.2) / 2, -lower_opening_width / 2, -0.1]) {
            cube([slider_length + 0.2, lower_opening_width, retaining_lip_height + 0.1]);
        }

        if (top_rail_width > 0 && number_relief_depth > 0) {
            translate([-(relief_length + 0.2) / 2, -relief_width / 2, cavity_top_z - 0.1]) {
                cube([relief_length + 0.2, relief_width, number_relief_depth + 0.1]);
            }
        }

        translate([0, 0, outer_height - top_thickness - 0.1]) {
            rounded_rectangle_prism(
                length = window_length,
                width = window_width,
                height = top_thickness + 0.2,
                radius = window_corner_radius
            );
        }
    }
}

module goal_counter_profile_preview(
    length = 120,
    profile_width = 25,
    profile_height = 15,
    retaining_lip_height = 1.4
) {
    color([0.72, 0.72, 0.72, 0.35]) {
        translate([-length / 2, -profile_width / 2, retaining_lip_height]) {
            cube([length, profile_width, profile_height]);
        }
    }
}