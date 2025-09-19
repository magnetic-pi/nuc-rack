# Improved NUC Mounting Piece for GMKtec NucBox M5 Plus

## Overview
This is an improved flat mounting piece designed to attach to the bottom of your GMKtec NucBox M5 Plus mini PC. It includes multiple mounting options and accommodates all the NUC's bottom features.

## Design Features

### Dimensions
- **Mounting Piece**: 150mm × 150mm × 4mm
- **NUC Compatibility**: 130mm × 130mm × 50mm
- **Screw Holes**: 3.5mm diameter for M3 screws
- **VESA Holes**: 4.2mm diameter for M4 screws (75mm pattern)

### Features
- **Center Fan Hole**: 80mm diameter hole for ventilation
- **Rubber Feet Cutouts**: 4 circular cutouts for the NUC's rubber feet
- **NUC Screw Mounts**: Two holes aligned with the NUC's brass inserts
- **VESA Mounting**: Standard 75mm VESA pattern for wall/arm mounting
- **Countersinks**: All screw holes have countersinks for flush mounting

## Mounting Options

### 1. NUC Attachment
- **Screw Size**: M3 screws (3mm diameter, 8-12mm length)
- **Hole Spacing**: 90mm apart horizontally
- **Purpose**: Secure the NUC to the mounting piece

### 2. VESA Mounting
- **Screw Size**: M4 screws (4mm diameter)
- **Pattern**: Standard 75mm VESA pattern
- **Purpose**: Mount to VESA-compatible arms, brackets, or wall mounts

### 3. Rubber Feet Accommodation
- **Cutout Size**: 12mm diameter
- **Position**: Four corners of the mounting piece
- **Purpose**: Allow NUC's rubber feet to contact the surface

### 4. Ventilation
- **Fan Hole**: 80mm diameter center hole
- **Purpose**: Maintain airflow for the NUC's cooling system

## Usage Instructions

### 1. Print the Mounting Piece
1. Open `nuc_mounting_piece.scad` in OpenSCAD
2. Press F5 to preview
3. Press F6 to render
4. Export as STL for 3D printing

### 2. Print Settings
- **Layer Height**: 0.2mm
- **Infill**: 20%
- **Supports**: Not required
- **Bed Adhesion**: Brim recommended
- **Material**: PLA, PETG, or ABS

### 3. Assembly Options

#### Option A: Desktop Mounting
1. **Align Holes**: Place the mounting piece under the NUC
2. **Insert Screws**: Thread M3 screws through the mounting piece into the NUC's brass inserts
3. **Tighten**: Secure the NUC to the mounting piece
4. **Place**: Set the assembly on a flat surface

#### Option B: VESA Mounting
1. **Attach NUC**: Secure NUC to mounting piece with M3 screws
2. **Mount to VESA**: Use M4 screws to attach to VESA-compatible mount
3. **Secure**: Tighten all screws securely

#### Option C: Wall Mounting
1. **Attach NUC**: Secure NUC to mounting piece
2. **Wall Bracket**: Use VESA holes to mount to wall bracket
3. **Cable Management**: Route cables through the center hole

## Customization

### Adjusting Hole Positions
If the holes don't align perfectly, modify these parameters:

```scad
// NUC screw holes
screw_hole_distance_x = 90; // Distance between holes
screw_hole_offset_y = 30;   // Distance from bottom edge

// VESA mounting
vesa_distance = 75;         // VESA pattern size
vesa_offset_x = 0;         // Horizontal offset
vesa_offset_y = -20;       // Vertical offset

// Rubber feet
rubber_feet_diameter = 12; // Diameter of feet cutouts
rubber_feet_offset = 15;   // Distance from edges
```

### Changing Dimensions
```scad
mount_piece_width = nuc_width + 20;   // Width of mounting piece
mount_piece_depth = nuc_depth + 20;   // Depth of mounting piece
mount_piece_thickness = 4;            // Thickness
fan_hole_diameter = 80;               // Center ventilation hole
```

## Troubleshooting

### Holes Don't Align
1. Measure the exact distance between your NUC's screw inserts
2. Update `screw_hole_distance_x` in the OpenSCAD file
3. Re-render and re-print

### VESA Mount Doesn't Fit
1. Verify your VESA mount uses 75mm pattern
2. Adjust `vesa_distance` if using different pattern
3. Check screw size compatibility (M4 recommended)

### Rubber Feet Don't Fit
1. Measure your NUC's rubber feet diameter
2. Update `rubber_feet_diameter` parameter
3. Adjust `rubber_feet_offset` if needed

### Fan Hole Too Small/Large
1. Measure your NUC's ventilation area
2. Update `fan_hole_diameter` parameter
3. Re-render and re-print

## Safety Notes
- Ensure the NUC is powered off before mounting
- Don't overtighten screws to avoid damaging the brass inserts
- Test the fit before final assembly
- Ensure proper ventilation when using VESA mounting

## License
This design is provided as-is for personal use. Modify as needed for your specific requirements. 