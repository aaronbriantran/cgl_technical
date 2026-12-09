#!/bin/bash

#sample and locus missingness
plink2 --vcf $1 --missing --out qc/missingness

#alt/minor allele frequency
#on the assumption that the reference allele is the major allele
plink2 --vcf candidate_EOPC_variants.vcf.gz --freq --out qc/freq

#hardy weinberg equilibrium
#in plink2, i believe this is taken directly from the bcftools calculation already provided
plink2 --vcf candidate_EOPC_variants.vcf.gz --hardy --out qc/hardy