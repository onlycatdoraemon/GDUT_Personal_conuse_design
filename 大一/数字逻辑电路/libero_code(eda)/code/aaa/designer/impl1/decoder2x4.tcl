# Created by Microsemi Libero Software 11.9.6.7
# Mon Nov 27 16:43:15 2023

# (OPEN DESIGN)

open_design "decoder2x4.adb"

# set default back-annotation base-name
set_defvar "BA_NAME" "decoder2x4_ba"
set_defvar "IDE_DESIGNERVIEW_NAME" {Impl1}
set_defvar "IDE_DESIGNERVIEW_COUNT" "1"
set_defvar "IDE_DESIGNERVIEW_REV0" {Impl1}
set_defvar "IDE_DESIGNERVIEW_REVNUM0" "1"
set_defvar "IDE_DESIGNERVIEW_ROOTDIR" {C:\Users\do'ra'e'mo'n\Desktop\aaa\designer}
set_defvar "IDE_DESIGNERVIEW_LASTREV" "1"


# import of input files
import_source  \
-format "edif" -edif_flavor "GENERIC" -netlist_naming "VERILOG" {../../synthesis/decoder2x4.edn} -merge_physical "no" -merge_timing "yes"
compile
report -type "status" {decoder2x4_compile_report.txt}
report -type "pin" -listby "name" {decoder2x4_report_pin_byname.txt}
report -type "pin" -listby "number" {decoder2x4_report_pin_bynumber.txt}

save_design
