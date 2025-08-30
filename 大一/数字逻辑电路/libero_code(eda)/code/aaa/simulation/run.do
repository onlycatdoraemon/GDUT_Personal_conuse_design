quietly set ACTELLIBNAME ProASIC3
quietly set PROJECT_DIR "C:/Users/do'ra'e'mo'n/Desktop/aaa"

if {[file exists postsynth/_info]} {
   echo "INFO: Simulation library postsynth already exists"
} else {
   file delete -force postsynth 
   vlib postsynth
}
vmap postsynth postsynth
vmap proasic3 "D:/libero/Designer/lib/modelsim/precompiled/vlog/proasic3"

vlog -vlog01compat -work postsynth "${PROJECT_DIR}/synthesis/decoder2x4.v"
vlog "+incdir+${PROJECT_DIR}/stimulus" -vlog01compat -work postsynth "${PROJECT_DIR}/stimulus/testbench.v"

vsim -L proasic3 -L postsynth  -t 1ps postsynth.testdecoder2x4
add wave /testdecoder2x4/*
run 1000ns
