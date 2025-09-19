// Improved Flat Mounting Piece for GMKtec NucBox M5 Plus
// Designed to attach to the bottom of the NUC using its existing screw inserts.
// Includes center fan hole, rubber feet cutouts, and VESA mounting options.
// Updated to fit within the frame interior cavity.
// Oriented flat for horizontal sliding into frame.

// NUC Dimensions (from user)
nuc_width = 130; // X-dimension of the NUC base
nuc_depth = 130; // Y-dimension of the NUC base
nuc_height = 55; // Z-dimension of the NUC

// Mounting piece dimensions - sized to be 5% larger than NUC
// NUC: 130×130mm, so tray should be 136.5×136.5mm (130 * 1.05)
mount_piece_width = 137; // 5% larger than NUC width (130 * 1.05)
mount_piece_depth = 137; // 5% larger than NUC depth (130 * 1.05)
mount_piece_thickness = 4; // Thickness for 3D printing

// Screw hole parameters (estimated from image analysis)
screw_hole_diameter = 3.5; // For M3 screws (common for these inserts)
screw_hole_distance_x = 90; // Horizontal distance between the two screw holes
screw_hole_offset_y = 30; // Distance from the bottom edge of the NUC to the screw holes

// VESA mount parameters (standard VESA 75mm pattern)
vesa_hole_diameter = 4.2; // For M4 screws
vesa_distance = 75; // Standard VESA 75mm pattern
vesa_offset_x = 0; // Center of mounting piece
vesa_offset_y = -20; // Offset from center

// Rubber feet parameters (adjusted based on actual NUC measurements)
rubber_feet_diameter = 12; // Diameter of rubber feet
rubber_feet_offset = 15; // Distance from edges to center of feet (closer by 1mm on X axis)

// Fan hole parameters (center ventilation area)
fan_hole_diameter = 84; // Large center hole for fan ventilation (5% larger)

// Calculate positions
screw_hole_pos_x = screw_hole_distance_x / 2;
screw_hole_pos_y = (mount_piece_depth / 2) - screw_hole_offset_y;

module mounting_piece() {
    difference() {
        // Main flat base - oriented flat for horizontal sliding
        translate([0, 0, mount_piece_thickness/2]) {
            cube([mount_piece_width, mount_piece_depth, mount_piece_thickness], center = true);
        }
        
        // Center fan hole - completely through
        translate([0, 0, mount_piece_thickness/2]) {
            cylinder(h = mount_piece_thickness + 2, d = fan_hole_diameter, $fn = 60, center = true);
        }
        
        // Rubber feet cutouts (4 corners) - completely through
        translate([mount_piece_width/2 - rubber_feet_offset +1, mount_piece_depth/2 - rubber_feet_offset, mount_piece_thickness/2]) {
            cylinder(h = mount_piece_thickness + 2, d = rubber_feet_diameter, $fn = 30, center = true);
        }
        translate([-mount_piece_width/2 + rubber_feet_offset -1, mount_piece_depth/2 - rubber_feet_offset, mount_piece_thickness/2]) {
            cylinder(h = mount_piece_thickness + 2, d = rubber_feet_diameter, $fn = 30, center = true);
        }
        translate([mount_piece_width/2 - rubber_feet_offset +1, -mount_piece_depth/2 + rubber_feet_offset, mount_piece_thickness/2]) {
            cylinder(h = mount_piece_thickness + 2, d = rubber_feet_diameter, $fn = 30, center = true);
        }
        translate([-mount_piece_width/2 + rubber_feet_offset -1, -mount_piece_depth/2 + rubber_feet_offset, mount_piece_thickness/2]) {
            cylinder(h = mount_piece_thickness + 2, d = rubber_feet_diameter, $fn = 30, center = true);
        }
        
        // Keyhole mounting slots (left and right) - completely through
        // Left keyhole slot
        //translate([-mount_piece_width/2 + 35, -mount_piece_depth/2 + 25, mount_piece_thickness/2]) {
          //  union() {
                // Wide circular opening for screw head
            //    cylinder(h = mount_piece_thickness + 2, d = 8, $fn = 30, center = true);
                // Narrow slot for screw shaft
            //    translate([0, -10, 0]) {
              //      cube([3, 20, mount_piece_thickness + 2], center = true);
            //    }
           // }
        //}
        
        // Right keyhole slot
        //translate([mount_piece_width/2 - 35, -mount_piece_depth/2 + 25, mount_piece_thickness/2]) {
         //   union() {
                // Wide circular opening for screw head
          //      cylinder(h = mount_piece_thickness + 2, d = 8, $fn = 30, center = true);
                // Narrow slot for screw shaft
          //      translate([0, -10, 0]) {
          //          cube([3, 20, mount_piece_thickness + 2], center = true);
          //      }
          //  }
       // }
        
        // Small circular screw holes (between keyholes, closer to bottom edge) - stepped design
        // Left screw hole
        translate([-27, -mount_piece_depth/2 + 24, mount_piece_thickness/2]) {
            union() {
                // Bottom 2mm - current size
                translate([0, 0, -mount_piece_thickness/2]) {
                    cylinder(h = 4, d = 3.2, $fn = 20, center = true);
                }
                // Top 2mm - 2.5 times bigger
                translate([0, 0, mount_piece_thickness/2 - 1]) {
                    cylinder(h = 2, d = 10, $fn = 20, center = true);
                }
            }
        }
        
        // Right screw hole
        translate([27, -mount_piece_depth/2 + 24, mount_piece_thickness/2]) {
            union() {
                // Bottom 2mm - current size
                translate([0, 0, -mount_piece_thickness/2]) {
                    cylinder(h = 4, d = 3.2, $fn = 20, center = true);
                }
                // Top 2mm - 2.5 times bigger
                translate([0, 0, mount_piece_thickness/2 - 1]) {
                    cylinder(h = 2, d = 10, $fn = 20, center = true);
                }
            }
        }
        

    }
}

// Render the mounting piece
difference() {
    
    mounting_piece();
    
    //translate([0, 20, 0])
    //cube([200, 100, 20], center = true);
    
    // Carved out axis labels (indented into base)
    // X-axis label
    translate([mount_piece_width/2 - 15, 0, mount_piece_thickness/2]) {
        linear_extrude(height = mount_piece_thickness + 2, center = true) {
            text("X", size = 4, halign = "center", valign = "center");
        }
    }
    
    // Y-axis label
    translate([0, mount_piece_depth/2 - 15, mount_piece_thickness/2]) {
        linear_extrude(height = mount_piece_thickness + 2, center = true) {
            text("Y", size = 4, halign = "center", valign = "center");
        }
    }
}


// Optional: Uncomment to visualize the NUC on top of the mounting piece
// This helps to confirm the alignment of the holes
/*
color([0.3, 0.3, 0.3, 0.5]) { // Semi-transparent gray for NUC visualization
    translate([0, 0, mount_piece_thickness + nuc_height / 2]) {
        cube([nuc_width, nuc_depth, nuc_height], center = true);
    }
}
*/ 