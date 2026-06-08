#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --job-name=raw_fastqc_a
#SBATCH --chdir=.
#
# runs fastqc on the raw reads from the first sequencing round.
# (mixed morphotype illumina)

#loading in global variables and functions
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#retrieving GP/YA sample name for this array from read level input txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $mix_illumina_input)

#making directory if it doesn't exist yet
mkdir -p ${repo_intermediates}/01a-mixed-short-rawQC

#running fastqc
apptainer exec \
    $fastqc_container \
    fastqc \
    -o "${repo_intermediates}/01a-mixed-short-rawQC" \
    "${mix_illumina_raw}/${sample_name}_R1.fastq.gz" \
    "${mix_illumina_raw}/${sample_name}_R2.fastq.gz"