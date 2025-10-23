# AD-plasma-inflammatory-biomarkers

## Background information

This repository describes the application of various interpretable machine learning algorithms to analyze a previously published Alzheimer's Disease plasma proteomic dataset by:

Ray S, Britschgi M, Herbert C, Takeda-Uchimura Y, Boxer A, Blennow K, Friedman LF, Galasko DR, Jutel M, Karydas A, Kaye JA, Leszek J, Miller BL, Minthon L, Quinn JF, Rabinovici GD, Robinson WH, Sabbagh MN, So YT, Sparks DL, Tabaton M, Tinklenberg J, Yesavage JA, Tibshirani R, Wyss-Coray T. Classification and prediction of clinical Alzheimer's diagnosis based on plasma signaling proteins. Nat Med. 2007 Nov;13(11):1359-62. doi: 10.1038/nm1653. PMID: 17934472.

The data file was downloaded from the Supplementary Materials: 41591_2007_BFnm1653_MOESM6_ESM.xls

This file includes standardized measures of 120 plasma proteins assessed with filter-based, arrayed sandwich ELISAs. According to the original paper, the samples were derived from patients who were diagnosed with Alzheimer’s disease (AD) at the time of plasma collection or matched cognitively normal (CN) controls, and the samples were archived from patients diagnosed with clinical symptoms by neurologists at various academic centers specializing in neurological or neurodegenerative diseases (Sun Health Research Institute, Oregon Health Sciences University, UC San Diego, University of Genoa, Göteborg University, University of Wroclaw, UC San Francisco, Stanford University). <br>

The original study provided data from 83 subjects as the training set (n=43 AD and n=40 CN), and 81 as the test set (n=42 AD and n=39 CN). Additional data provided in the original study, which were also analyzed in this study included the following: (i) subjects diagnosed with other dementia (OD) (n=11 OD total, with n=8 Frontotemporal dementia (FTD) and n=3 Corticobasal degeneration (CBD)), (ii) subjects diagnosed with mild cognitive impairment (MCI) at the time of plasma collection, who developed AD after 2-5 years of follow-up (n=22 MCI-AD), (iii) subjects diagnosed with MCI at the time of plasma collection, who developed OD (n=8 MCI-OD total, with n=1 MCI-FTD, n=3 MCI-Lewy Body dementia (LBD), and n=3 MCI-Vascular dementia (VaD)), and (iv) subjects diagnosed with MCI at the time of plasma collection, who remained as MCI patients after 4-6 years of follow up (n=17 MCI-MCI).

<br>

## Algorithms used to develop AD vs. cognitively normal control classification models using this dataset

**Penalized regression:**

* **Empirical Bayesian Lasso (EBlasso)** <br> 
X. Cai, A. Huang, and S. Xu, “Fast empirical Bayesian LASSO for multiple quantitative trait locus mapping,” BMC Bioinformatics, vol. 12, no. 1, p. 211, May 2011, doi: 10.1186/1471-2105-12-211.


* **Empirical Bayesian Elastic Net (EBEN)** <br>
A. Huang, S. Xu, and X. Cai, “Empirical Bayesian elastic net for multiple quantitative trait locus mapping,” Heredity, vol. 114, no. 1, Art. no. 1, Jan. 2015, doi: 10.1038/hdy.2014.79. <br>


**Gradient Boosted Decision Trees:**

* **eXtreme Gradient Boosting (XGBoost)** <br> 
T. Chen and C. Guestrin, “XGBoost: A Scalable Tree Boosting System,” Proceedings of the 22nd ACM SIGKDD International Conference on Knowledge Discovery and Data Mining, pp. 785–794, Aug. 2016, doi: 10.1145/2939672.2939785.


* **Light Gradient Boosting Machine (LightGBM)** <br> 
G. Ke et al., “LightGBM: A highly efficient gradient boosting decision tree,” Proceedings of the 31st International Conference on Neural Information Processing Systems (NIPS’17), pp. 3149–3157, 2017, doi: 10.1046/j.1365-2575.1999.00060.x. <br>


**Tabular deep learning:**

* **TabNet** <br>
S. O. Arik and T. Pfister, “TabNet: Attentive Interpretable Tabular Learning,” Dec. 09, 2020, arXiv: arXiv:1908.07442. doi: 10.48550/arXiv.1908.07442.


* **Tabular Prior-Data Fitted Network (TabPFN)** <br>
N. Hollmann, S. Müller, K. Eggensperger, and F. Hutter, “TabPFN: A Transformer That Solves Small Tabular Classification Problems in a Second,” presented at the The Eleventh International Conference on Learning Representations, Sept. 2022. Accessed: May 15, 2024. openreview.net/forum?id=cp5PvcI6w8_

<br>

## Files provided and the analyses performed

R version 4.4.2 and Python version 3.12.3 were used. <br>

* **renv.lock** <br> For R package version consistency. 


* **requirements.txt** <br> For Python library version consistency.


* **dataset_preprocessing.R** <br> How the original 41591_2007_BFnm1653_MOESM6_ESM.xls datafile was processed to generate the dataset for the AD vs. control training set (**AD_plasma_protein.xlsx**), AD vs. control test set (**AD_plasma_protein_test.xlsx**), MCI to AD or OD, or remaining as MCI after follow-up (**AD_plasma_protein_MCI.xlsx**), and OD (**AD_plasma_protein_testOD.xlsx**) for subsequent analyses.


* **ADprot_eblasso_eben_results.Rmd** <br> EBlasso and EBEN model construction and evaluation with ROC curves and accuracy, sensitivity/recall, specificity, PPV/precision and NPV measures - **ADprot_eblasso_eben_results.html** output provided.


* **ADprot_xgb_lgbm_tabpfn_tabnet.ipynb**  <br> XGBoost, LightGBM, TabNet, and TabPFN model construction - **ADprot_xgb_lgbm_tabpfn_tabnet.html** output provided.


* **ADprot_ROCcurves_xgb_lgbm_tabnet_tabpfn.Rmd**  <br> XGBoost, LightGBM, TabNet, and TabPFN model evaluation with ROC curves and accuracy, sensitivity/recall, specificity, PPV/precision and NPV measures - **ADprot_ROCcurves_xgb_lgbm_tabnet_tabpfn.html** output provided.
