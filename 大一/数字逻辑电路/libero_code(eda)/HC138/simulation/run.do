quietly set ACTELLIBNAME ProASIC3
quietly set PROJECT_DIR "D:/experiment/HC138"

if {[file exists postsynth/_info]} {
   echo "INFO: Simulation library postsynth already exists"
} else {
   file delete -force postsynth 
   vlib postsynth
}
vmap postsynth postsynth
vmap proasic3 "D:/libero/Designer/lib/modelsim/precompiled/vlog/proasic3"

vlog -vlog01compat -work postsynth "${PROJECT_DIR}/synthesis/HC138.v"
vlog "+incdir+${PROJECT_DIR}/stimulus" -vlog01compat -work postsynth "${PROJECT_DIR}/stimulus/HC138test.v"

vsim -L proasic3 -L postsynth  -t 1ps postsynth.HC138test
add wave /HC138test/*
run 1000ns
