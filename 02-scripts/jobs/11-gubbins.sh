#!/bin/bash
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=gubbins
#SBATCH --chdir=.

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#making output directory
mkdir -p ${repo_intermediates}/11-gubbins

apptainer exec \
    $gubbins_container \
    run_gubbins.py \
    --prefix  ${repo_intermediates}/11-gubbins/MAB \
    ${repo_intermediates}/10-panaroo/core_gene_alignment_filtered.aln