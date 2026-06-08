#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=busco
#SBATCH --chdir=.

#loading in global variables and functions
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#retrieving GP/YA sample name for this array from read level input txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $samples_assemblies)

mkdir -p ${repo_intermediates}/06-busco

apptainer exec \
    $busco_container \
    busco \
    -i "${repo_intermediates}/04-shovill/${sample_name}/spades.fasta" \
    -m "genome" \
    -l ${busco_db} \
    -o ${sample_name} \
    --out_path ${repo_intermediates}/06-busco \
    --offline
