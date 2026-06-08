#!/bin/bash
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=panaroo
#SBATCH --chdir=.

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#consolidating panaroo inputs
annotated_genomes=(${repo_intermediates}/09-bakta/*/*.gff3)

#making output directory
mkdir -p ${repo_intermediates}/10-panaroo

#running panaroo
apptainer exec \
    $panaroo_container \
    panaroo \
    -i ${annotated_genomes[@]}\
    -t ${SLURM_CPUS_PER_TASK} \
    -o ${repo_intermediates}/10-panaroo \
    --clean-mode sensitive \
    --alignment core \
    --core_threshold 0.95
