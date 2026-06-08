#!/bin/bash
#
# dispatcher script - makes sbatch calls robust to number of specified samples

#loading in global variables
source ./02-scripts/runtime/path-config.sh
source ${repo_runtime}/general-functions.sh

#getting sbatch array sizes based on txt lines
a1=$(count_lines $mix_illumina_input)
b1=$(count_lines $separate_nanopore_input)
c1=$(count_lines $separate_illumina_input)


B=$(count_lines $samples_assemblies)
b1=$(count_lines $mix_illumina_assemblies)
C=$(count_lines $samples_pangenome)
D=$(count_lines $samples_dBG)

#call specified job
case "$1" in
    01a)
        sbatch --array=1-$a1 --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/01a-mixed-short-qc.sh ;;
    01b)
        sbatch --array=1-$b1 --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/01b-separate-long-qc.sh ;;
    01c)
        sbatch --array=1-$c1 --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/01c-separate-short-qc.sh ;;
    02a)
        sbatch --array=1-$a1 --output=$scratch_tmp_folder/%x_%A_%a.out \
        ${repo_jobs}/02a-mixed-short-fastp.sh ;;
    02b)
        sbatch --array=1-$c1 --output=$scratch_tmp_folder/%x_%A_%a.out \
        ${repo_jobs}/02b-separate-short-fastp.sh ;;
    cleaned_fastqc)
        sbatch --array=1-$A --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/03-cleaned-fastqc.sh ;;
    04a)
        sbatch --array=1-$b1 --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/04a-shovill.sh ;;
    shovill)
        sbatch --array=1-$B --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/04-shovill.sh ;;
    quast)
        sbatch --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/05-quast.sh ;;
    busco)
        sbatch --array=1-$B --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/06-busco.sh ;;
    checkm2)
        sbatch --array=1-$B --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/07-checkm2.sh ;;
    multiqc)
        sbatch --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/08-multiqc.sh ;;
    bakta)
        sbatch --array=1-$C --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/09-bakta.sh ;;
    panaroo)
        sbatch --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/10-panaroo.sh ;;
    gubbins)
        sbatch --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/11-gubbins.sh ;;
    bifrost)
        sbatch --array=1-$D --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/12-bifrost.sh ;;
    bubblegun)
        sbatch --array=1-$D --output=$scratch_tmp_folder/%x_%j.out \
        ${repo_jobs}/13-bubblegun.sh ;;
    *)
        echo "Not a valid job" ;;
esac