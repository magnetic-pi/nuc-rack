# NUC Frame System for GMKtec NucBox M5 Plus

## Overview
This is a rack-mountable frame system designed specifically for the GMKtec NucBox M5 Plus mini PC. The frame provides secure mounting, excellent ventilation, and stacking capabilities for multiple units.

## Design Features

### Frame Specifications
- **Dimensions**: 140mm × 140mm × variable height
- **Material**: 3D printed plastic (PLA, PETG, or ABS)
- **Compatibility**: GMKtec NucBox M5 Plus (130×130×55mm)
- **Rack Mounting**: Standard 19-inch rack compatible

### Key Features
- **Bolt Hole System**: 4 corner bolt holes for secure assembly
- **Stacking Notches**: Interlocking tabs and notches for multiple frame stacking
- **Enhanced Ventilation**: Large circular ventilation window + perimeter slots
- **Port Access**: Dedicated openings for SD card and side ports
- **Tray Slots**: Built-in slots for optional mounting trays

## Frame Components

### 1. Main Frame (`nuc_frame.scad`)
- **Purpose**: Primary housing for the NUC
- **Features**: 
  - Interior cavity sized for NucBox M5 Plus
  - Ventilation windows and port access
  - Bolt holes and stacking notches
  - Tray mounting slots

### 2. Bolt System
- **Bolt Size**: #10 (2.38125mm) - commonly available
- **Hole Pattern**: 4 corner holes for threaded rods
- **Assembly**: Long threaded rods hold multiple frames together

### 3. Ventilation System
- **Center Hole**: 90mm diameter circular ventilation
- **Perimeter Slots**: 4 additional ventilation slots
- **Purpose**: Matches NUC's circular grille pattern

## Customization Options

### Bolt Size Selection
```scad
bolt_size = 2.38125; // #10 (recommended)
// Alternative options:
// bolt_size = 3.175;    // 1/4 inch
// bolt_size = 2.778125; // #12
```

### Frame Quantity
```scad
number_to_fit = 6; // [4:Compact, 6:Standard, 8:Maximum]
```

### Stacking Configuration
```scad
notches_enabled = true; // Enable/disable stacking notches
notch_fudge = 0.3;     // Adjust stacking tolerance
```

## Assembly Instructions

### 1. Print Frame Components
1. Open `nuc_frame.scad` in OpenSCAD
2. Adjust parameters as needed
3. Render (F6) and export as STL
4. Print with recommended settings

### 2. Recommended Print Settings
- **Layer Height**: 0.2mm
- **Infill**: 20-30%
- **Supports**: Minimal (mostly self-supporting)
- **Bed Adhesion**: Brim recommended
- **Material**: PLA, PETG, or ABS

### 3. Hardware Requirements
- **Threaded Rods**: #10-24 or M3 threaded rods
- **Nuts**: Matching nuts for threaded rods
- **Washers**: Flat washers for even pressure distribution
- **Length**: Rods should be long enough for your stack height

### 4. Assembly Steps
1. **Prepare Hardware**: Cut threaded rods to desired length
2. **Stack Frames**: Align notches and tabs between frames
3. **Insert Rods**: Thread rods through corner holes
4. **Secure Assembly**: Add nuts and washers, tighten evenly
5. **Mount NUCs**: Place NUCs in frame cavities
6. **Rack Mount**: Attach to 19-inch rack using standard hardware

## Ventilation Features

### Primary Ventilation
- **Center Window**: 90mm diameter hole for main fan
- **Position**: Aligns with NUC's circular ventilation grille
- **Purpose**: Maintains optimal airflow for cooling

### Secondary Ventilation
- **Perimeter Slots**: 4 additional ventilation slots
- **Size**: 10mm × variable length
- **Purpose**: Additional airflow around device perimeter

### Port Access
- **SD Card Access**: Dedicated opening for SD card slot
- **Side Ports**: Large opening for USB, audio, and other ports
- **Audio Jack Groove**: Special groove for audio cable routing

## Stacking System

### Notch and Tab Design
- **Tabs**: Protruding elements on top of each frame
- **Notches**: Recessed areas on bottom of each frame
- **Interlock**: Tabs fit into notches of adjacent frames
- **Stability**: Prevents lateral movement between frames

### Stacking Configuration
- **Single Frame**: Use with notches disabled
- **Multiple Frames**: Enable notches for stacking
- **End Frames**: Can disable notches on end pieces
- **Height Calculation**: Automatic based on `number_to_fit`

## Rack Integration

### 19-inch Rack Compatibility
- **Standard Mounting**: Uses standard 19-inch rack hardware
- **Height Optimization**: Fits 6 units in standard rack space
- **Flexible Configuration**: Adjustable for 4-8 units per rack

### Mounting Options
1. **Direct Mounting**: Attach frames directly to rack rails
2. **Bracket Mounting**: Use standard rack brackets
3. **Custom Mounting**: Adapt to existing rack infrastructure

## Troubleshooting

### Print Issues
- **Warping**: Use brim and proper bed adhesion
- **Overhangs**: Most features are self-supporting
- **Accuracy**: Ensure proper layer height and infill

### Assembly Issues
- **Tight Fit**: Adjust `bolt_hole_fudge` for easier assembly
- **Stacking Problems**: Adjust `notch_fudge` for better fit
- **Ventilation**: Ensure center hole aligns with NUC grille

### Hardware Issues
- **Bolt Size**: Verify bolt diameter matches `bolt_size`
- **Threaded Rods**: Ensure sufficient length for your stack
- **Nuts and Washers**: Use appropriate sizes for your bolts

## Customization Examples

### Compact Configuration
```scad
number_to_fit = 4;        // More compact fit
bolt_hole_fudge = 0.3;    // Looser bolt fit
notch_fudge = 0.5;        // Looser stacking fit
```

### Maximum Density
```scad
number_to_fit = 8;        // Maximum units per rack
bolt_hole_fudge = 0.1;    // Tighter bolt fit
notch_fudge = 0.2;        // Tighter stacking fit
```

### Custom Ventilation
```scad
// Adjust ventilation hole size
// In the cylinder command, change r=45 to desired radius
```

## Safety Notes
- Ensure proper ventilation for all NUCs in the stack
- Don't overtighten bolts to avoid frame damage
- Test fit before final assembly
- Consider thermal management for dense configurations

## License
This design is provided as-is for personal and educational use. Modify as needed for your specific requirements. 