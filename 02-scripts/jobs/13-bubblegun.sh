#!/bin/bash
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=bubblegun
#SBATCH --chdir=.

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#retrieving GP/YA sample name for this array from read level input txt
sample_name=$(sed "${SLURM_ARRAY_TASK_ID}q;d" $samples_dBG)
bifrost_file="${repo_intermediates}/12-bifrost/${sample_name}/${sample_name}.gfa"

#if unzipped bifrost file doesn't exist, then unzip first.
if ! test -e "${bifrost_file}"; then
    gunzip "${bifrost_file}.gz"
fi

#making and setting outdir
mkdir -p ${repo_intermediates}/13-bubblegun/${sample_name}
outdir=${repo_intermediates}/13-bubblegun/${sample_name}

#Running bubblegun
apptainer exec \
    $bubblegun_container \
    BubbleGun \
    -g ${bifrost_file} \
    bchains \
    --fasta ${outdir}/${sample_name}_bubbles.fasta \
    --bubble_json ${outdir}/${sample_name}_bubbles.json \
    --chains_gfa ${outdir}/${sample_name}_bubbles.gfa