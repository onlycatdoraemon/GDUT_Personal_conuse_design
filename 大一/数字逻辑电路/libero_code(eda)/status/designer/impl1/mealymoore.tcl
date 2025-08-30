# Created by Microsemi Libero Software 11.9.6.7
# Thu Dec 28 22:50:26 2023

# (OPEN DESIGN)

open_design "mealymoore.adb"

# set default back-annotation base-name
set_defvar "BA_NAME" "mealymoore_ba"
set_defvar "IDE_DESIGNERVIEW_NAME" {Impl1}
set_defvar "IDE_DESIGNERVIEW_COUNT" "1"
set_defvar "IDE_DESIGNERVIEW_REV0" {Impl1}
set_defvar "IDE_DESIGNERVIEW_REVNUM0" "1"
set_defvar "IDE_DESIGNERVIEW_ROOTDIR" {D:\experiment\status\designer}
set_defvar "IDE_DESIGNERVIEW_LASTREV" "1"

backannotate -format "SDF" -language "VERILOG" -netlist

save_design
