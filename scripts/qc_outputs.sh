#!/bin/bash

#sample and locus missingness
plink2 --vcf $1 --missing --out qc/missingness

#alt/minor allele frequency
#on the assumption that the reference allele is the major allele
plink2 --vcf $1 --freq --out qc/freq

#hardy weinberg equilibrium
#in plink2, i believe this is taken directly from the bcftools calculation already provided
plink2 --vcf $1 --hardy --out qc/hardy

#genotype counts for HWE QQ plots
plink2 --vcf $1 --geno-counts --out qc/geno_counts