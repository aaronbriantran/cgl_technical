# cgl_technical

This is the repository for code pertaining to my technical interview for the CGL Computational Biologist position.

Should the interview close at anytime, I will take down this repository accordingly.

The flow of the code goes:
qc_outputs.sh > qc_filtering.ipynb > hw_qq.R > qc_filtration.sh > fix_formats.sh > assoc.sh > adj.sh > assoc_analysis.ipynb

Abstract:
We perform an association study on a panel of 3364 variants on chromosome 18 identified as likely causal drivers of early onset pancreatic cancer (EOPC) in a CRISPR panel. Controlling for sex, BMI, smoking history, and population substructure, we find 92 variants associated (p<0.05) with increased risk of EOPC. The strongest variant, a deletion at position 69384208, nearly met the Bonferroni adjusted threshold. Associated loci do not cluster, and rare variants are not overrepresented among associated loci. In conjunction with in vitro experimental data, these associations highlight likely candidates for true causal variants of EOPC and indicate the dispersed, highly polygenic genetic architecture of this disease. Future studies should use these associations to prioritize cell-type and population specific analyses that can further isolate these variants' effects, or employ multiomic and somatic approaches to identify the causal mechanism of the strongest variants.
