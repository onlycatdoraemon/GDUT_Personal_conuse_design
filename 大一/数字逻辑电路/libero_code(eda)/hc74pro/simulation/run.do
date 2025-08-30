quietly set ACTELLIBNAME ProASIC3
quietly set PROJECT_DIR "D:/experiment/hc74pro"

if {[file exists postsynth/_info]} {
   echo "INFO: Simulation library postsynth already exists"
} else {
   file delete -force postsynth 
   vlib postsynth
}
vmap postsynth postsynth
vmap proasic3 "D:/libero/Designer/lib/modelsim/precompiled/vlog/proasic3"

vlog -vlog01compat -work postsynth "${PROJECT_DIR}/synthesis/HC74.v"
vlog "+incdir+${PROJECT_DIR}/stimulus" -vlog01compat -work postsynth "${PROJECT_DIR}/stimulus/test74.v"

vsim -L proasic3 -L postsynth  -t 1ps postsynth.HC74test
add wave /HC74test/*
run 1000ns
