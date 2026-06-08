#!/bin/bash
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=bakta
#SBATCH --chdir=.

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#getting sample name
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $samples_pangenome)

mkdir -p ${repo_intermediates}/09-bakta

apptainer exec \
    $bakta_container \
    bakta \
    --db ${bakta_db} \
    --output ${repo_intermediates}/09-bakta/${sample_name} \
    --prefix ${sample_name} \
    --threads ${SLURM_CPUS_PER_TASK} \
    --force \
    ${repo_intermediates}/04-shovill/${sample_name}/contigs.fasta 





