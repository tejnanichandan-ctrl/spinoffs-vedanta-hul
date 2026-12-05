# Rebuild every figure and the workings. Run from the repo root: Rscript run_all.R
scripts <- sort(list.files("R", pattern = "^[0-9]{2}_.*\\.R$", full.names = TRUE)); scripts <- setdiff(scripts, "R/00_setup.R")
for (s in scripts) { message("running ", s); source(s, local = new.env()) }
sink("workings/workings_output.txt"); source("workings/workings.R"); sink()
message("workings written to workings/workings_output.txt")
