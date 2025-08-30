quietly set ACTELLIBNAME ProASIC3
quietly set PROJECT_DIR "D:/experiment/HC112"

if {[file exists ../designer/impl1/simulation/postlayout/_info]} {
   echo "INFO: Simulation library ../designer/impl1/simulation/postlayout already exists"
} else {
   file delete -force ../designer/impl1/simulation/postlayout 
   vlib ../designer/impl1/simulation/postlayout
}
vmap postlayout ../designer/impl1/simulation/postlayout
vmap proasic3 "D:/libero/Designer/lib/modelsim/precompiled/vlog/proasic3"

vlog -vlog01compat -work postlayout "${PROJECT_DIR}/designer/impl1/HC112_ba.v"
vlog "+incdir+${PROJECT_DIR}/stimulus" -vlog01compat -work postlayout "${PROJECT_DIR}/stimulus/HC112test.v"

vsim -L proasic3 -L postlayout  -t 1ps -sdfmax /newone=${PROJECT_DIR}/designer/impl1/HC112_ba.sdf postlayout.HC112test
add wave /HC112test/*
run 1000ns
