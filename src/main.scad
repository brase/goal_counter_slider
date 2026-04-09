include <parameters.scad>
use <lib/goal_counter.scad>

$fn = segment_count;

goal_counter_disc(
    diameter = counter_diameter,
    height = counter_height,
    rim_height = rim_height,
    rim_thickness = rim_thickness,
    center_hole_diameter = center_hole_diameter,
    marker_count = marker_count,
    marker_diameter = marker_diameter,
    marker_depth = marker_depth
);