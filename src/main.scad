include <parameters.scad>
use <lib/goal_counter.scad>

$fn = segment_count;

goal_counter_slider(
    profile_width = profile_width,
    profile_height = profile_height,
    fit_clearance_total = fit_clearance_total,
    height_clearance_total = height_clearance_total,
    slider_length = slider_length,
    slider_width = slider_width,
    top_thickness = top_thickness,
    retaining_lip_height = retaining_lip_height,
    lower_rail_width = lower_rail_width,
    window_length = window_length,
    window_width = window_width,
    window_corner_radius = window_corner_radius,
    outer_side_radius = outer_side_radius,
    outer_top_radius = outer_top_radius,
    top_rail_width = top_rail_width,
    number_relief_depth = number_relief_depth
);

if ($preview && show_profile_preview) {
    goal_counter_profile_preview(
        length = profile_preview_length,
        profile_width = profile_width,
        profile_height = profile_height,
        retaining_lip_height = retaining_lip_height
    );
}