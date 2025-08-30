# Created by Microsemi Libero Software 11.9.6.7
# Wed Dec 27 23:16:17 2023

# (OPEN DESIGN)

open_design "HC161.adb"

# set default back-annotation base-name
set_defvar "BA_NAME" "HC161_ba"
set_defvar "IDE_DESIGNERVIEW_NAME" {Impl1}
set_defvar "IDE_DESIGNERVIEW_COUNT" "1"
set_defvar "IDE_DESIGNERVIEW_REV0" {Impl1}
set_defvar "IDE_DESIGNERVIEW_REVNUM0" "1"
set_defvar "IDE_DESIGNERVIEW_ROOTDIR" {D:\experiment\HC161\designer}
set_defvar "IDE_DESIGNERVIEW_LASTREV" "1"

backannotate -format "SDF" -language "VERILOG" -netlist

save_design
