#!/bin/bash

#write VCF to PLINK2 style binary format
plink2 --vcf candidate_EOPC_variants.vcf.gz --make-pgen --out data_formatted/var

#input filters as described in qc_filtering.ipynb
plink2 --pfile data_formatted/var \
       --maf 0.037 \
       --mind 0.02 \
       --geno 0.05 \
       --hwe 1e-6 midp keep-fewhet \
       --make-pgen \
       --out data_formatted/filtered
