#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=16G
#SBATCH --time=01:00:00
#SBATCH --job-name=multiqc
#SBATCH --chdir=.

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#consolidating both raw and assembly qc folders
qc_folders=(
    ${repo_intermediates}/01-raw-fastqc \
    ${repo_intermediates}/03-cleaned-fastqc \
    ${repo_intermediates}/05-quast \
    ${repo_intermediates}/06-busco \
    ${repo_intermediates}/07-checkm2
    )

mkdir -p ${repo_intermediates}/08-multiqc

apptainer exec \
    $multiqc_container \
    multiqc ${qc_folders[@]} \
    -o ${repo_intermediates}/08-multiqc/ \
    --force