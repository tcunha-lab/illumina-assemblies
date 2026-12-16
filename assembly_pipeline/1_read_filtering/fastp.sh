#!/bin/bash

## Quality trimming with fastp
## Sofia Orellana, August 2025

# Edit the file paths and sample name below for your specific files

# Activate conda environment
source /home/sofiorellana/miniconda3/etc/profile.d/conda.sh
conda activate illuminagenomes

# Move to scratch project
cd /scratch/sofiorellana/eastern_pacific/genome_assemblies 

# Making directory
mkdir -p fastp

# EDIT THESE LINES FOR YOUR SAMPLE:
SAMPLE="Acanthais-brevidentata-USNM1664731"
R1="/scratch/sofiorellana/eastern_pacific/raw_data/Acanthais_brevidentata/Acanthais_brevide_CKDL210011705-1a_HF5GLDSX2_L4_1.fq.gz"
R2="/scratch/sofiorellana/eastern_pacific/raw_data/Acanthais_brevidentata/Acanthais_brevide_CKDL210011705-1a_HF5GLDSX2_L4_2.fq.gz"

OUT_R1="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Acanthais_brevidentata/${SAMPLE}_trimmed_R1.fastq.gz"
OUT_R2="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Acanthais_brevidentata/${SAMPLE}_trimmed_R2.fastq.gz"

HTML_REPORT="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Acanthais_brevidentata/${SAMPLE}_fastp_report.html"

LOG_FILE="/scratch/sofiorellana/eastern_pacific/genome_assemblies/fastp/Acanthais_brevidentata/${SAMPLE}_fastp.log"

echo starting fastp > ${LOG_FILE}

# Run fastp 
fastp -i ${R1} -I ${R2} -o ${OUT_R1} -O ${OUT_R2} --html ${HTML_REPORT} --thread 16 --qualified_quality_phred 20 --length_required 50 --detect_adapter_for_pe --trim_poly_g >> ${LOG_FILE} 2>&1 # >> redirects the output to the file (if we use only one > it will overwrite)
	
echo Done >> ${LOG_FILE} 
