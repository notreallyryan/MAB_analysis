#!/bin/bash
#
# shell file for loading correct containers and setting path values

# =========================================================================
# SOFTWARE VERSIONS USED DURING ANALYSIS
# =========================================================================
#
# fastp      0.23.2
# fastqc     0.12.1
# krakentools 1.2
# shovill    1.1.0
# busco      5.4.3
# quast      5.2.0
# checkm2    1.1.0
# multiqc    1.35
# snippy     4.6.0
# bakta      1.11.0
# panaroo    1.3.2
# gubbins    3.3.5
# bifrost    1.3.5
# bubblegun  1.2.0
#
# Last verified: 2026-06-02
#
# =========================================================================

#loading necessary apptainer module
module load apptainer

# =========================================================================
# ROOT PATH CONFIGURATION
# change these as needed
# =========================================================================

project_repo="/home/cyan_rhoi/MAB"
scratch_tmp_folder="/home/cyan_rhoi/scratch" #All Slurm log/error files go here
container_folder="/scratch/group_share/singularity_imgs"

mix_illumina_raw="/project/def-sponsor03/01_mixed_morphotype_illumina"
separate_nanopore_raw="/project/def-sponsor03/02_separated_morphotype_nanopore"
separate_illumina_raw="/project/def-sponsor03/03_separated_morphotype_illumina"

# =========================================================================
# REFERENCE 
# =========================================================================
reference="/project/def-sponsor03/MAB_reference/Mycobacteroides_abscessus_ATCC_19977.fasta"

# =========================================================================
# DATABASE CONFIGURATION
# add/change the required containers here
# =========================================================================

busco_db="/scratch/group_share/databases/busco/v4/bacteria_odb10"
checkm2_db="/scratch/group_share/databases/checkm2/uniref100.KO.1.dmnd"
bakta_db="/scratch/group_share/databases/bakta/v6.0/db-light"

# =========================================================================
# CONTAINER CONFIGURATION
# add/change the required containers here
# =========================================================================

#raw read processing
fastp_container="${container_folder}/fastp-0.23.2--h79da9fb_0.img"

#read-level QC
fastqc_container="${container_folder}/fastqc-0.12.1--hdfd78af_0.img"
nanostat_container="${container_folder}/depot.galaxyproject.org-singularity-nanostat-1.6.0--pyhdfd78af_0.img"

#Assembly
shovill_container="${container_folder}/shovill-1.1.0--0.img"

#Assembly-level QC
busco_container="${container_folder}/busco-5.4.3--pyhdfd78af_0.img"
quast_container="${container_folder}/quast-5.2.0--py39pl5321h2add14b_1.img"
checkm2_container="${container_folder}/depot.galaxyproject.org-singularity-checkm2-1.1.0--pyh7e72e81_1.img"

#multiqc
multiqc_container="${container_folder}/depot.galaxyproject.org-singularity-multiqc-1.35--pyhdfd78af_0.img"

#phylogenetic tree construction
snippy_container="${container_folder}/depot.galaxyproject.org-singularity-snippy-4.6.0--hdfd78af_2.img"
bakta_container="${container_folder}/depot.galaxyproject.org-singularity-bakta-1.11.0--pyhdfd78af_0.img"
panaroo_container="${container_folder}/panaroo-1.3.2--pyhdfd78af_0.img"
gubbins_container="${container_folder}/depot.galaxyproject.org-singularity-gubbins-3.3.5--py39pl5321he4a0461_0.img"

#de Brujin Graph Construction
bifrost_container="${container_folder}/bifrost-1.3.5--h5ca1c30_3.sif"

#Bubble caller
bubblegun_container="${container_folder}/depot.galaxyproject.org-singularity-bubblegun-1.2.0--pyhdfd78af_0.img"

# =========================================================================
# EXPORT ALL VARIABLES
# =========================================================================

#Exporting manually defined path(s)
export project_repo
export scratch_tmp_folder

#Exporting the input/output files relative to the project_repo
export repo_scripts_dir="${project_repo}/02-scripts"
export repo_input_data="${project_repo}/03-inputs"
export repo_intermediates="${project_repo}/04-intermediates"
export repo_outdir="${project_repo}/05-results"
export repo_otherdir="${project_repo}/06-other"

#Export relative path to subfolders
export repo_runtime="${repo_scripts_dir}/runtime"
export repo_jobs="${repo_scripts_dir}/jobs"

#Exporting input specification files relative to input subfolder
export repo_sample_names="${repo_input_data}/sample_names.csv"

#exporting input config files:
export mix_illumina_input="${repo_input_data}/01-mix_illumina_input.txt"
export separate_nanopore_input="${repo_input_data}/02-separate_nanopore_input.txt"
export separate_illumina_input="${repo_input_data}/03-separate_illumina_input.txt"

export mix_illumina_assemblies="${repo_input_data}/04-mix_illumina_assemble.txt"
export samples_assemblies="${repo_input_data}/samples_assemblies.txt"
export samples_pangenome="${repo_input_data}/samples_pangenome.txt"
export samples_dBG="${repo_input_data}/samples_dBG.txt"

#exporting raw data locations
export mix_illumina_raw
export separate_nanopore_raw
export separate_illumina_raw

# =========================================================================
# EXPORT REFERENCE + ALL DATABASES
# =========================================================================
export reference
export busco_db
export checkm2_db
export bakta_db

# =========================================================================
# EXPORT ALL CONTAINERS
# =========================================================================
export fastp_container
export fastqc_container
export nanostat_container
export shovill_container
export busco_container
export quast_container
export checkm2_container
export multiqc_container
export snippy_container
export bakta_container
export panaroo_container
export gubbins_container
export bifrost_container
