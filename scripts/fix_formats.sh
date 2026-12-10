#!/bin/bash

#isolate phenotypes, add 1 to every case/control, change column name
awk '{print $1,$2}' phenotypes.tsv > phenotype_pruned.tsv
awk 'NR>1 {$2++} 1' phenotype_pruned.tsv > phenotype_added.tsv
awk 'NR==1 {$1="#IID"} 1' phenotype_added.tsv > phenotype_fixed.tsv

#isolate covariates, change column name
#unused covariates are included; exclusion criteria and modeling choices described in the associations script
awk '{print $1,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12}' phenotypes.tsv > covariates_pruned.tsv
awk 'NR==1 {$1="#IID"} 1' covariates_pruned.tsv > covariates_fixed.tsv