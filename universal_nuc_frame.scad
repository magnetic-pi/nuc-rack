// NUC Frame for GMKtec NucBox M5 Plus
// Rack-mountable frame with bolt holes, stacking notches, and ventilation
// Updated for horizontal mounting piece insertion
// Simplified with only circular bottom ventilation
// Adjusted to accommodate larger mounting tray (137×137mm)
// Imports mounting tray to generate precise cutout with 3% buffer

// Import the mounting tray dimensions and module
use <nuc_mounting_tray.scad>;

// Define the mounting tray dimensions locally for compatibility
mount_piece_width = 137;  // Width of mounting tray (5% larger than NUC)
mount_piece_depth = 137;  // Depth of mounting tray (5% larger than NUC)
mount_piece_thickness = 4; // Thickness of mounting tray

/* [Bolt holes in the corners] */

// Pick the size of the long threaded rods that run through
// the corners and hold everything together.
//
// These are the sizes that are commonly available at
// Home Depot or Lowes:
//
// 1/4 inch: 3.175
// #12     : 2.778125
// #10     : 2.38125 (default and recommended)
//
// Note: you should pick the same size and fudge factor
// for the ear parts.
bolt_size = 2.38125;

// Make the bolt holes this much bigger than the size of the bolt
// to give a more comfortable fit
bolt_hole_fudge = 0.2; // [0:0.25:1]

/* [Notches and tabs for stacking] */

// You can optionally omit the notches for the frame on the end
// that joins with an ear with no tabs. For all of the others
// you should leave this at its default of true.
notches_enabled = true;

// Make the slot this much taller than the tabs
// to give a more comfortable fit.
notch_fudge = 0.3; // [0:0.25:1]

/* [Size] */

// The default is to fit 6 units in a standard rack.
// 6 is a good fit for the larger NucBox M5 Plus units.
// You can adjust this based on your rack space and needs.
number_to_fit = 6; // [4:Compact fit, 6:Standard fit, 8:Maximum fit]

/* [Hidden] */
// make the screw holes this much bigger than the
// actual screw for a more comfortable fit
// (a bigger number here will make the screws fit looser)
screw_hole_fudge = 0.15;

height = (450.85 - 20) / number_to_fit;

// Updated dimensions for NucBox M5 Plus (130×130×55mm) and larger mounting tray
width = 155.25;  // Increased to accommodate 137mm tray + clearance + groove extensions
length = 150; // Increased to accommodate 137mm tray + clearance

// The height of the notches and tabs
notch_height = 2;

// epsilon is used to slightly overlap pieces to help the previewer
epsilon = 0.001;

bolt_radius = bolt_size + bolt_hole_fudge;

outer_wall_thickness = 12;
inner_wall_thickness = 7;
back_wall_thickness = 5;
wall_diff = outer_wall_thickness - inner_wall_thickness;
floor_depth = 3;
tray_depth = 5;
tray_slot_depth = 2.5;
spacer_depth = 3;

// Updated window dimensions for NucBox M5 Plus
sd_window_width = 110;  // Increased by 40% from 60 to 84mm
sd_window_height = height - (tray_depth + floor_depth)*2;
near_pillar_width = 20;  // Increased for larger device
far_pillar_width = 15;   // Increased for larger device
floor_window_width = sd_window_width;
floor_window_border = (width - floor_window_width - outer_wall_thickness*2) / 2;
floor_window_length = length - back_wall_thickness - floor_window_border*2;
port_window_width = length - near_pillar_width - far_pillar_width;
port_window_frame_height = floor_depth + tray_depth + spacer_depth - notch_height;

// Clearance for horizontal insertion with 3% buffer
insertion_clearance = mount_piece_thickness + (mount_piece_thickness * 0.03); // 3% buffer

// Relative positioning variables for groove (adjusts with frame dimensions)
groove_x_offset = 3; // 3mm wider on X axis (increased by 2mm on each side)
groove_y_front_extension = 15; // 15mm extension on front
groove_y_back_extension = 1; // 1mm cut into back side
groove_y_position = 7; // 7mm back from front face
groove_buffer = mount_piece_thickness * 0.03; // 3% buffer

module nuc_frame() {
    difference() {
        union() {
            // the main block
            cube([width, length, height]);
            
            // the tabs
            translate([ wall_diff,
                        near_pillar_width + wall_diff,
                        height - epsilon]) {
                cube([  inner_wall_thickness - 2,
                        length - near_pillar_width - far_pillar_width - wall_diff*2,
                        notch_height + epsilon]);
            }
            translate([ width - outer_wall_thickness + 2,
                        near_pillar_width + wall_diff,
                        height - epsilon]) {
                cube([  inner_wall_thickness - 2,
                        length - near_pillar_width - far_pillar_width - wall_diff*2,
                        notch_height + epsilon]);
            }
        }

        // carve out the interior with extra clearance for horizontal insertion
        translate([outer_wall_thickness, -epsilon, floor_depth]) {
            cube(  [width - outer_wall_thickness*2,
                    length - back_wall_thickness + epsilon,
                    height + notch_height - floor_depth + epsilon]);
        }


        // Groove for mounting tray insertion - allows tray to slide in horizontally
        // Positioned to align with blue tray and create proper groove
        // Uses relative positioning variables to adjust with frame dimensions
        // Y position adjusted to proper depth for tray insertion
        color("red") {
            translate([outer_wall_thickness - groove_buffer - groove_x_offset, 
                      (length/2) - (mount_piece_depth/2) - groove_y_front_extension - epsilon, 
                      floor_depth + mount_piece_thickness/2]) {
                cube([  width - outer_wall_thickness*2 + (groove_buffer * 2) + (groove_x_offset * 2),
                        mount_piece_depth + groove_y_front_extension + groove_y_back_extension + epsilon,
                        mount_piece_thickness + groove_buffer + 0.50]);
            }
        }

        // punch a hole for the sd card/access
        translate([ (width - sd_window_width) / 2,
                    length - back_wall_thickness - epsilon,
                    tray_depth + floor_depth]) {
            cube([  sd_window_width,
                    back_wall_thickness + 2*epsilon,
                    height - port_window_frame_height - tray_depth - floor_depth + notch_height]);
        }

        // punch a hole for side port access
        translate([ -epsilon,
                    near_pillar_width,
                    port_window_frame_height + notch_height]) {
            cube([  width + 2*epsilon,
                    port_window_width,
                    height - port_window_frame_height*2]);
        }

        // Simple circular ventilation cutout at bottom
        translate([ width/2,
                    length/2,
                    -epsilon]) {
            cylinder(
                h=floor_depth + 2*epsilon,
                r=63, // Increased by 40% (45 * 1.4 = 63)
                center=false,
                $fn=360);
        }
        
        // Y letter at bottom of circle (cutout)
        translate([width/2, length/2 - 70, floor_depth/2]) {
            linear_extrude(height = floor_depth + 2*epsilon, center = true) {
                text("Y", size = 4, halign = "center", valign = "center");
            }
        }
        
        // Y letter at top of circle (cutout)
        translate([width/2, length/2 + 67, floor_depth/2]) {
            linear_extrude(height = floor_depth + 2*epsilon, center = true) {
                text("Y", size = 4, halign = "center", valign = "center");
            }
        }

        if (notches_enabled) {
            // cut the notches in the bottom
            translate([ -epsilon,
                        near_pillar_width + wall_diff,
                        -epsilon]) {
                cube([  outer_wall_thickness - 2 + epsilon,
                        length - near_pillar_width - far_pillar_width - wall_diff*2,
                        notch_height + notch_fudge + epsilon]);
            }
            translate([ width - outer_wall_thickness + 2,
                        near_pillar_width + wall_diff,
                        -epsilon]) {
                cube([  outer_wall_thickness - 2 + epsilon,
                        length - near_pillar_width - far_pillar_width - wall_diff*2,
                        notch_height + notch_fudge + epsilon]);
            }
        }

        // cut out the sides to make them thinner
        polyhedron(
            points = [
                [ wall_diff, length-far_pillar_width-wall_diff, height+notch_height+epsilon],
                [ wall_diff, near_pillar_width+wall_diff,       height+notch_height+epsilon],
                [ wall_diff, length-far_pillar_width-wall_diff, -epsilon],
                [ wall_diff, near_pillar_width+wall_diff,       -epsilon],
                [-wall_diff, length-far_pillar_width+wall_diff, height+notch_height+epsilon],
                [-wall_diff, near_pillar_width-wall_diff,       height+notch_height+epsilon],
                [-wall_diff, length-far_pillar_width+wall_diff, -epsilon],
                [-wall_diff, near_pillar_width-wall_diff,       -epsilon]
            ],
            faces = [
                [1,0,2,3],
                [4,5,7,6],
                [0,4,6,2],
                [6,7,3,2],
                [7,5,1,3],
                [5,4,0,1]
            ],
            convexity = 10);
        polyhedron(
            points = [
                [width-wall_diff, near_pillar_width+wall_diff,       height+notch_height+epsilon],
                [width-wall_diff, length-far_pillar_width-wall_diff, height+notch_height+epsilon],
                [width-wall_diff, near_pillar_width+wall_diff,       -epsilon],
                [width-wall_diff, length-far_pillar_width-wall_diff, -epsilon],
                [width+wall_diff, near_pillar_width-wall_diff,       height+notch_height+epsilon],
                [width+wall_diff, length-far_pillar_width+wall_diff, height+notch_height+epsilon],
                [width+wall_diff, near_pillar_width-wall_diff,       -epsilon],
                [width+wall_diff, length-far_pillar_width+wall_diff, -epsilon]
            ],
            faces = [
                [1,0,2,3],
                [4,5,7,6],
                [0,4,6,2],
                [6,7,3,2],
                [7,5,1,3],
                [5,4,0,1]
            ],
            convexity = 10);

        // drill the bolt holes
        for (a=[[outer_wall_thickness/2, near_pillar_width/2],
                [outer_wall_thickness/2, length - far_pillar_width/2],
                [width - outer_wall_thickness/2, near_pillar_width/2],
                [width - outer_wall_thickness/2, length - far_pillar_width/2]]) {
            translate([a[0], a[1], -epsilon]) {
                cylinder(   h=height + notch_height + 2*epsilon,
                            r=bolt_radius,
                            center=false,
                            $fn=360);
            }
        }
    }
}

// Render the frame
nuc_frame();

module show_mounting_tray() {
    // Show the mounting tray inside the frame for visualization
    // Positioned 40mm forward on Y axis to visualize slide-in
    color([0.2, 0.6, 0.8, 0.7]) { // Semi-transparent blue for tray
        translate([width/2, length/2 - 40, floor_depth + mount_piece_thickness/2]) {
            mounting_piece();
        }
    }
}

// Render the mounting tray visualization
//show_mounting_tray();