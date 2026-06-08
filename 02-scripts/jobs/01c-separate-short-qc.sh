#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --job-name=raw_fastqc_c
#SBATCH --chdir=.
#
# runs fastqc on the raw reads from the third sequencing round.
# (separated morphotype illumina)

#loading in global variables and functions
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#retrieving GP/YA sample name for this array from read level input txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $separate_illumina_input)

#making directory if it doesn't exit
mkdir -p ${repo_intermediates}/01c-raw-fastqc

#running fastqc
apptainer exec \
    $fastqc_container \
    fastqc \
    -o "${repo_intermediates}/01c-raw-fastqc" \
    "${separated_illumina}/${sample_name}_R1.fastq.gz" \
    "${separated_illumina}/${sample_name}_R2.fastq.gz"