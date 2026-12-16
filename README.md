# Novel genome assemblies for tem Eastern Pacific marine gastropods
This repository contains the scripts used to filter reads, estimate genome size and heterozygosity, assemble, and evaluate draft genomes of ten intertidal gastropod species from Pacific Panama. 

The assemblies were built from 150 bp Illumina paired-end whole-genome reads. Each species was assembled with three short-read assemblers (SPAdes, Platanus and MEGAHIT), each with and without redundancy reduction by Redundans, and one assembly per species was selected based on BUSCO completeness, with N50 used to break near-ties.

Species: *Acanthais brevidentata*, *Crepidula incurva*, *Diodora alta*, *Fissurella virescens*, *Lottia filosa*, *Nerita funiculata*, *Scurria stipulata*, *Siphonaria palmata*, *Tegula picta*, *Vasula melones*.

## Folders in repository:

[Assembly Pipeline](assembly_pipeline): instructions and scripts used to filter reads, estimate genome size, and assemble and evaluate genomes.

[Figures](figures): R code for Figures 1 (genomic characteristics) and Figure 2 (assembler comparison).

## Data availability
NCBI SRA, BioProject TBD.<br>
Loyola ecommons TBD.<br>

## Citation
Rebolledo S.O, Alde N, Collin R, Cunha TJ. 2026. **Novel genome assemblies for ten Eastern Pacific marine gastropods**. *Scientific Data* (in prep). DOI: TBD