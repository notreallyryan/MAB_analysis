#!/bin/bash
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=Snippy_prep

#activating conda environment with snippy
source /project/share/tools/anaconda3/etc/profile.d/conda.sh
conda activate snippy

snippy_multi=/home/cyan_rhoi/MAB_separated/Analysis_B/OTHERDIR/snippy_multi.sh

#actually running the damn thing finally
bash "$snippy_multi"
