#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=16G
#SBATCH --time=01:00:00
#SBATCH --job-name=checkm2
#SBATCH --chdir=.

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#making directory
mkdir -p ${repo_intermediates}/07-checkm2

#running checkm2
apptainer exec \
    $checkm2_container \
    checkm2 predict \
    -t $SLURM_CPUS_PER_TASK \
    --force \
    -x ".fa" \
    --database_path ${checkm2_db} \
    --input ${repo_otherdir}/04-shovill/*/contigs.fasta \
    --output-directory ${repo_intermediates}/04-assembly_qc/checkm