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
    --test-missing midp \
    --glm single-prec-cc hide-covar \
    --adjust \
    --out assoc/unadj


# This model uses a logistic model to see if the covariates and any of the loci explain variation
# in the probability of having the cancer phenotype.

# I select a few covariates, including smoking history, BMI, sex, and PCs computed on common germline variants.
# I describe my logic below.

# Smoking history: Smoking is a very strong driver and risk factor for pancreatic cancer. It may prematurely induce
# cancer, causing EOPC cases that should be attributed to somatic/environmental effects instead of germline variation.
# By including it as a covariate, we eliminate any confounding by random associations between loci and the chance of smoking.

# The American Cancer Society describes obesity and high BMI as strong risk factors for pancreatic cancer. It stands to reason
# that there is a direct causal channel from obesity to pancreatic cancer--because the pancreas is a digestive organ, it is plausible
# that obesity causes inflammation that increases the risk of cancer in the pancreas. To eliminate possible confounding by random association
# between genetic loci and obesity, we include this as a covariate. It is possible that the causal channel of EOPC risk loci flows directly
# through obesity, but these variants are matched with the CRISPR panel, where it is likely not possible for obesity to be replicated as a
# causal channel in vitro. We should expect these variants to be acting directly to increase cancer risk, not through a covariate.
# CITE: https://www.cancer.org/cancer/types/pancreatic-cancer/causes-risks-prevention/risk-factors.html

# The same source above also notes that men tend to have slightly higher rates of pancreatic cancer. We should not
# expect much covariation between genetic loci in chromosome 18 and biological sex. In fact, the risk factors of chromosome 18
# should largely be independent of biological sex, so we can include it as a covariate to remove any random confounding that could occur by chance.

# PCs 1-5 are, according to the sample information description, derived from the common germline variants. This likely includes variants
# outside of our CRISPR matched set. The largest axes of genetic variation among common loci are determined by local population
# admixture, so the inclusion of these PCs allows correction for confounding by population substructure. Some subpopulations may happen to have
# more EOPC patients in our sample (e.g. because of access to diagnosis) and also carry a given allele more often. However, this does not
# mean the allele should be associated with cancer. This allows us to control for population structure.

# Notably, I do not include age as a covariate in this model. Age is used in constructing the phenotype, as EOPC patients must be less than
# 50 years old. A cursory look at the data indicates that many of the EOPC-positive patients are right under the 50 year cutoff--including
# age as a covariate would give it far too much explanatory power because of the circular inclusion of a covariate that defines the outcome.

# I also do not include ancestry label as a covariate because it is already better described by the PCs, which give a more quantitative,
# nuanced view of population structure instead of broad world regions. At best, this feature would be collinear with the PCs, and at worst
# it could mislead because ancestry labels don't label genetic covariation with population structure as precisely as the PCs do.

# Finally, I model allele dosage effects additively in this model. That is, as the model calibrates the association between a locus and
# the outcome, it assumes that having two alternate alleles at one locus confers twice the risk that the heterozygous genotype does relative
# to the homozygous reference genotype.