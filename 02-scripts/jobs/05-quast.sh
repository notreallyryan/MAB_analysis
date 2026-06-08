#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=quast
#SBATCH --chdir=/home/cyan_rhoi/MAB

#loading in global variables and functions
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#making directory
mkdir -p ${repo_intermediates}/05-quast

apptainer exec \
    $quast_container \
    quast.py \
    ${repo_intermediates}/04-shovill/*/contigs.fa \
    -t $SLURM_CPUS_PER_TASK \
    -r ${reference} \
    -o ${repo_intermediates}/05-quast
    