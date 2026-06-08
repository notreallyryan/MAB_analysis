#!/bin/bash
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=24:00:00
#SBATCH --job-name=Snippy_prep

source /project/share/tools/anaconda3/etc/profile.d/conda.sh
conda activate snippy

#making the input tsv file for snippy multi
#here, put ALL of the files, including the outgroup.
#note that the outgroup has to be at the TOP of this tsv list, 
#as IQ-tree defaults to the first sequnece in the msa file as the root.
NAMES=/home/cyan_rhoi/MAB_separated/data/NOMENCLATURE_LOOKUP.csv
FASTP=/home/cyan_rhoi/MAB_separated/Analysis_B/01_FASTP
SNIPPY_TSV=/home/cyan_rhoi/MAB_separated/Analysis_B/OTHERDIR/snippy_input.tsv
REFERENCE=/home/cyan_rhoi/MAB_separated/data/REFERENCE/Mycobacteroides_abscessus_ATCC_19977.fasta
OUTGROUP=/home/cyan_rhoi/MAB_separated/data/OUTGROUP/mChelonae_CCUG_47445.fasta
OUTDIR=/home/cyan_rhoi/MAB_separated/Analysis_B/02_SNIPPY
SNIPPY_MULTI=/home/cyan_rhoi/MAB_separated/Analysis_B/OTHERDIR/snippy_multi.sh

#adding outgroup at top
echo -e "${OUTDIR}/m_Chelonae\t${OUTGROUP}" > "$SNIPPY_TSV"

#adding regular samples
for i in $(awk -F, 'NR>1 {print $3}' "$NAMES")
do
    r1="${FASTP}/${i}.R1.fastq.gz"
    r2="${FASTP}/${i}.R2.fastq.gz"

    echo -e "${OUTDIR}/$i\t$r1\t$r2">> "$SNIPPY_TSV"
done 

#using the snippy_input.tsv file to make the snippy_multi.sh file
snippy-multi "$SNIPPY_TSV" --ref "$REFERENCE" --cpus 8 > "$SNIPPY_MULTI"


