#!bin/bash
#SBATCH --cpus-per-task=2
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=Gubbins

#loading conda environment for gubbins
#Gubbins uses a separate conda environment, as it could not be resolved with other packages.
source /project/share/tools/anaconda3/etc/profile.d/conda.sh
conda activate gubbins

INPUT=/home/cyan_rhoi/MAB_separated/Analysis_B/02_SNIPPY/core.aln
OUTPUT=/home/cyan_rhoi/MAB_separated/Analysis_B/03_GUBBINS/MAB

run_gubbins.py --prefix $OUTPUT $INPUT