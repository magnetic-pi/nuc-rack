# NUC Frame Assembly Guide

## Updated Frame System - Horizontal Insertion

The frame has been updated to allow the mounting piece to slide in horizontally without needing to be angled. This makes assembly much easier and more reliable.

## Assembly Steps

### 1. Prepare Components
- **Frame**: Print the updated `nuc_frame.scad`
- **Mounting Piece**: Print the `nuc_mounting_piece.scad`
- **NUC**: GMKtec NucBox M5 Plus
- **Hardware**: M3 screws for NUC mounting

### 2. Mount NUC to Mounting Piece
1. **Align Holes**: Place the mounting piece under the NUC
2. **Insert Screws**: Thread M3 screws through the mounting piece into the NUC's brass inserts
3. **Tighten**: Secure the NUC to the mounting piece
4. **Verify**: Ensure the NUC is securely attached

### 3. Insert Assembly into Frame
1. **Orient Frame**: Position frame with the front opening facing you
2. **Slide In**: Insert the NUC + mounting piece assembly horizontally through the front opening
3. **Position**: Slide the assembly to the back of the frame
4. **Verify Fit**: Ensure the NUC is properly seated and ventilation holes align

### 4. Stack Multiple Frames (Optional)
1. **Align Notches**: Stack frames using the interlocking notches and tabs
2. **Insert Rods**: Thread long bolts through the corner holes
3. **Secure**: Add nuts and washers, tighten evenly
4. **Repeat**: Add more NUC assemblies as needed

## Key Design Changes

### Horizontal Insertion Slot
- **Location**: Front of the frame (opposite the back wall)
- **Width**: Full width of the interior cavity
- **Height**: Matches the mounting piece thickness
- **Clearance**: 2mm extra clearance for easy sliding

### Removed Tray Slots
- **Reason**: No longer needed with horizontal insertion
- **Benefit**: Cleaner design and easier assembly
- **Alternative**: Mounting piece provides all necessary support

## Advantages of Horizontal Insertion

### 1. **Easier Assembly**
- No need to angle the NUC during insertion
- Reduced risk of damage to components
- More intuitive assembly process

### 2. **Better Access**
- Easy to remove and replace NUCs
- No need to disassemble the entire frame stack
- Quick maintenance and upgrades

### 3. **Improved Reliability**
- Less stress on mounting hardware
- Reduced risk of misalignment
- More secure mounting

## Troubleshooting

### Mounting Piece Won't Slide In
1. **Check Dimensions**: Verify mounting piece is 150×150×4mm
2. **Clearance**: The frame has 2mm extra clearance
3. **Orientation**: Ensure mounting piece is oriented correctly
4. **Obstructions**: Check for any print artifacts blocking the slot

### NUC Doesn't Fit Properly
1. **Ventilation Alignment**: Ensure center hole aligns with NUC's grille
2. **Port Access**: Verify all ports are accessible through frame openings
3. **Mounting Security**: Check that screws are tight and secure

### Frame Stacking Issues
1. **Notch Alignment**: Ensure notches and tabs align properly
2. **Bolt Holes**: Verify all bolt holes line up between frames
3. **Tightening**: Don't overtighten bolts to avoid frame damage

## Customization Options

### Adjust Insertion Clearance
```scad
insertion_clearance = 2; // Increase for looser fit, decrease for tighter
```

### Modify Frame Dimensions
```scad
width = 140;   // Frame width
length = 140;  // Frame length
height = (450.85 - 20) / number_to_fit; // Frame height
```

### Change Mounting Piece Size
If you modify the mounting piece dimensions, update these parameters:
```scad
mount_piece_width = 150;  // Width of mounting piece
mount_piece_depth = 150;  // Depth of mounting piece
mount_piece_thickness = 4; // Thickness of mounting piece
```

## Safety Notes
- Ensure NUC is powered off before assembly
- Don't force the mounting piece if it doesn't slide easily
- Check all ventilation openings are clear
- Verify proper alignment before final tightening

## Maintenance
- **Regular Cleaning**: Remove dust from ventilation openings
- **Inspection**: Check mounting security periodically
- **Replacement**: Easy to replace individual NUCs without disassembling entire stack 