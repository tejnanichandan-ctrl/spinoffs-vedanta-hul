# Rebuild every figure and the workings. Run from the repo root: Rscript run_all.R
scripts <- sort(list.files("R", pattern = "^[0-9]{2}_.*\\.R$", full.names = TRUE)); scripts <- setdiff(scripts, "R/00_setup.R")
for (s in scripts) { message("running ", s); source(s, local = new.env()) }
# presentation versions of the charts (figures/ppt/)
for (s in sort(list.files("R/ppt", pattern = "^0[1-9]_.*\\.R$", full.names = TRUE))) { message("running ", s); source(s, local = new.env()) }
sink("workings/workings_output.txt"); source("workings/workings.R"); sink()
message("workings written to workings/workings_output.txt")
# case-competition chart set used in the final deck (figures/ppt2/)
for (s in sort(list.files("R/ppt2", pattern = "^0[1-9]_.*\\.R$", full.names = TRUE))) { message("running ", s); source(s, local = new.env()) }
source("R/essay2/essay_figures.R")
