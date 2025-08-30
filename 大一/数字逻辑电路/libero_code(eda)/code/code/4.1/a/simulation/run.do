quietly set ACTELLIBNAME ProASIC3
quietly set PROJECT_DIR "C:/Users/do'ra'e'mo'n/Desktop/code/code/4.1/a"

if {[file exists postsynth/_info]} {
   echo "INFO: Simulation library postsynth already exists"
} else {
   file delete -force postsynth 
   vlib postsynth
}
vmap postsynth postsynth
vmap proasic3 "D:/libero/Designer/lib/modelsim/precompiled/vlog/proasic3"

vlog -vlog01compat -work postsynth "${PROJECT_DIR}/synthesis/model41.v"
vlog "+incdir+${PROJECT_DIR}/stimulus" -vlog01compat -work postsynth "${PROJECT_DIR}/stimulus/modeltest.v"

vsim -L proasic3 -L postsynth  -t 1ps postsynth.modeltestt
add wave /modeltestt/*
run 1000ns
