#!/bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=01:00:00
#SBATCH --job-name=fastp_b
#SBATCH --chdir=.

#loading in global variables and functions
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#retrieving GP/YA sample name for this array from read level input txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $separate_illumina_input)

#making directory if it doesn't exist
mkdir -p ${repo_intermediates}/02b-fastp/${sample_name}
outdir=${repo_intermediates}/02b-fastp/${sample_name}

# running default fastp
apptainer exec \
    $fastp_container \
    fastp \
    -i "${separate_illumina_raw}/${sample_name}_R1.fastq.gz"\
    -I "${separate_illumina_raw}/${sample_name}_R2.fastq.gz"\
    -o "${outdir}/${sample_name}.R1.fastq.gz" \
    -O "${outdir}/${sample_name}.R2.fastq.gz" \
    -h "${outdir}/${sample_name}_fastp.html" \
    -j "${outdir}/${sample_name}_fastp.json" \


