# Created by Microsemi Libero Software 11.9.6.7
# Wed Dec 27 10:48:26 2023

# (OPEN DESIGN)

open_design "HC00.adb"

# set default back-annotation base-name
set_defvar "BA_NAME" "HC00_ba"
set_defvar "IDE_DESIGNERVIEW_NAME" {Impl1}
set_defvar "IDE_DESIGNERVIEW_COUNT" "1"
set_defvar "IDE_DESIGNERVIEW_REV0" {Impl1}
set_defvar "IDE_DESIGNERVIEW_REVNUM0" "1"
set_defvar "IDE_DESIGNERVIEW_ROOTDIR" {D:\experiment\hc00\designer}
set_defvar "IDE_DESIGNERVIEW_LASTREV" "1"


# import of input files
import_source  \
-format "edif" -edif_flavor "GENERIC" -netlist_naming "VERILOG" {../../synthesis/HC00.edn} -merge_physical "no" -merge_timing "yes"
compile
report -type "status" {HC00_compile_report.txt}
report -type "pin" -listby "name" {HC00_report_pin_byname.txt}
report -type "pin" -listby "number" {HC00_report_pin_bynumber.txt}

save_design
