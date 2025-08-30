quietly set ACTELLIBNAME ProASIC3
quietly set PROJECT_DIR "E:/Homework/DigitalLogic/34Homework/asset/code/4.8/a"

if {[file exists presynth/_info]} {
   echo "INFO: Simulation library presynth already exists"
} else {
   file delete -force presynth 
   vlib presynth
}
vmap presynth presynth
vmap proasic3 "D:/Microsemi/Libero_SoC_v11.9/Designer/lib/modelsim/precompiled/vlog/proasic3"

vlog -vlog01compat -work presynth "${PROJECT_DIR}/hdl/model.v"
vlog "+incdir+${PROJECT_DIR}/stimulus" -vlog01compat -work presynth "${PROJECT_DIR}/stimulus/modeltest.v"

vsim -L proasic3 -L presynth  -t 1ps presynth.modeltest
add wave /modeltest/*
run 1000ns
