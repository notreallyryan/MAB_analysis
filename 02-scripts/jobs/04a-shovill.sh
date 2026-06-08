#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=shovill
#SBATCH --chdir=.

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#getting the appropriate file for the job array based on assembly txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $mix_illumina_assemblies)

#making directory
mkdir -p ${repo_intermediates}/04a-shovill

#running shovill
apptainer exec \
    $shovill_container \
    shovill \
    --outdir "${repo_intermediates}/04a-shovill/${sample_name}"\
    --R1 "${repo_intermediates}/02a-fastp/${sample_name}/${sample_name}.R1.fastq.gz" \
    --R2 "${repo_intermediates}/02a-fastp/${sample_name}/${sample_name}.R2.fastq.gz" \
    --force