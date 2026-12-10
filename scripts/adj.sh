#!/bin/bash

genotypes="data_formatted/var"
phenotypes="samp_info/phenotype_fixed.tsv"
covariates="samp_info/covariates_fixed.tsv"

plink2 \
    --pfile ${genotypes} \
    --pheno ${phenotypes} \
    --covar ${covariates} \
    --covar-name smoking_history, bmi, sex, PC1, PC2, PC3, PC4, PC5 \
    --covar-variance-standardize \
    --adjust-file assoc/unadj.pancreas_cancer.glm.logistic.hybrid test=ADD

mv plink2* assoc
