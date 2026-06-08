#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --job-name=raw_fastqc_b
#SBATCH --chdir=.
#
# runs fastqc on the raw reads from the first sequencing round.
# (separated morphotype nanopore)

#loading in global variables and functions
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#retrieving GP/YA sample name for this array from read level input txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $separate_nanopore_input)

#making directory if it doesn't exist yet
mkdir -p ${repo_intermediates}/01b-separate-long-nanostat

#running nanostat
apptainer exec \
    $nanostat_container \
    NanoStat \
    --fastq ${separate_nanopore_raw}/${sample_name}/*.fastq.gz \
    -o "${repo_intermediates}/01b-separate-long-nanostat" \
    -n "${sample_name}" \
    -t $SLURM_CPUS_PER_TASK
