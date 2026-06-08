#!/bin/bash
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=24:00:00
#SBATCH --job-name=bifrost
#SBATCH --chdir=/home/cyan_rhoi/MAB

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#getting the appropriate file for the job array based on assembly txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $samples_dBG)
rough_sample=${repo_intermediates}/03-shovill/${sample_name}R/spades.fasta
smooth_sample=${repo_intermediates}/03-shovill/${sample_name}S/spades.fasta

#making directory so that it actually exists
mkdir -p ${repo_intermediates}/12-bifrost/${sample_name}

#running bifrost
apptainer exec \
    $bifrost_container \
    Bifrost build \
    --input-ref-file ${rough_sample} ${smooth_sample} \
    --output-file ${repo_intermediates}/12-bifrost/${sample_name}/${sample_name} \
    --threads ${SLURM_CPUS_PER_TASK} \
    --colors \
    --verbose
