# Preprocess the supplementary file - first download 41591_2007_BFnm1653_MOESM6_ESM.xlx

#Ray S, Britschgi M, Herbert C, Takeda-Uchimura Y, Boxer A, Blennow K, Friedman LF, Galasko DR, Jutel M, Karydas A, Kaye JA, Leszek J, Miller BL, Minthon L, Quinn JF, Rabinovici GD, Robinson WH, Sabbagh MN, So YT, Sparks DL, Tabaton M, Tinklenberg J, Yesavage JA, Tibshirani R, Wyss-Coray T. Classification and prediction of clinical Alzheimer's diagnosis based on plasma signaling proteins. Nat Med. 2007 Nov;13(11):1359-62. doi: 10.1038/nm1653. Epub 2007 Oct 14. PMID: 17934472.

library(readxl)
library(xlsx)

###Training set
AD_plasma_protein <- read_excel("41591_2007_BFnm1653_MOESM6_ESM.xls", sheet = 1)

AD_plasma_protein$CLASS <- gsub("_1$", "", AD_plasma_protein$CLASS)

names(AD_plasma_protein)[grep("AD", names(AD_plasma_protein))] <- paste0("AD_", seq_along(grep("AD", names(AD_plasma_protein))))

names(AD_plasma_protein)[grep("NDC", names(AD_plasma_protein))] <- paste0("CN_", seq_along(grep("NDC", names(AD_plasma_protein))))

AD_plasma_protein <- AD_plasma_protein[,c(1,45:ncol(AD_plasma_protein),2:44)]

write.xlsx2(data.frame(AD_plasma_protein), file="AD_plasma_protein.xlsx", row.names=F)


###Test set
AD_plasma_protein_testOD <- read_excel("41591_2007_BFnm1653_MOESM6_ESM.xls", sheet = 2)

AD_plasma_protein_testOD$CLASS <- gsub("_1$", "", AD_plasma_protein_testOD$CLASS)

AD_plasma_protein_test <- AD_plasma_protein_testOD[,c(1,grep("AD|NDC", colnames(AD_plasma_protein_testOD)))]

names(AD_plasma_protein_test)[grep("AD", names(AD_plasma_protein_test))] <- paste0("AD_T", seq_along(grep("AD", names(AD_plasma_protein_test))))

names(AD_plasma_protein_test)[grep("NDC", names(AD_plasma_protein_test))] <- paste0("CN_T", seq_along(grep("NDC", names(AD_plasma_protein_test))))

AD_plasma_protein_test <- AD_plasma_protein_test[,c(1,44:ncol(AD_plasma_protein_test),2:43)]

write.xlsx2(data.frame(AD_plasma_protein_test), file="AD_plasma_protein_test.xlsx", row.names=F)

###OD set
AD_plasma_protein_testOD <- AD_plasma_protein_testOD[,c(1,grep("OD", colnames(AD_plasma_protein_testOD)))]

names(AD_plasma_protein_testOD)[grep("OD", names(AD_plasma_protein_testOD))] <- paste0("OD_T", seq_along(grep("OD", names(AD_plasma_protein_testOD))))

write.xlsx2(data.frame(AD_plasma_protein_testOD), file="AD_plasma_protein_testOD.xlsx", row.names=F)

###MCI set

MCIdat_colnames <- read_excel("41591_2007_BFnm1653_MOESM6_ESM.xls", sheet = 3, n_max = 1, col_names = T)

names(MCIdat_colnames)[grep("MCI-AD", names(MCIdat_colnames))] <- paste0("MCI-AD_", seq_along(grep("MCI-AD", names(MCIdat_colnames))))

names(MCIdat_colnames)[grep("MCI-OD", names(MCIdat_colnames))] <- paste0("MCI-OD-", as.character(MCIdat_colnames[1,grep("MCI-OD", names(MCIdat_colnames))]))

names(MCIdat_colnames)[grep("MCI-OD-FTD", names(MCIdat_colnames))] <- paste0("MCI-OD-FTD_", seq_along(grep("MCI-OD-FTD", names(MCIdat_colnames))))

names(MCIdat_colnames)[grep("MCI-OD-Lewy", names(MCIdat_colnames))] <- paste0("MCI-OD-LewyBody_", seq_along(grep("MCI-OD-Lewy", names(MCIdat_colnames))))

names(MCIdat_colnames)[grep("MCI-OD-VaD", names(MCIdat_colnames))] <- paste0("MCI-OD-VaD_", seq_along(grep("MCI-OD-VaD", names(MCIdat_colnames))))

names(MCIdat_colnames)[grep("MCI-MCI", names(MCIdat_colnames))] <- paste0("MCI-MCI_", seq_along(grep("MCI-MCI", names(MCIdat_colnames))))


AD_plasma_protein_MCI <- read_excel("41591_2007_BFnm1653_MOESM6_ESM.xls", sheet = 3, range = cell_limits(c(2, 1), c(122, NA)))

colnames(AD_plasma_protein_MCI) <- colnames(MCIdat_colnames)

AD_plasma_protein_MCI$CLASS <- gsub("_1$", "", AD_plasma_protein_MCI$CLASS)

write.xlsx2(data.frame(AD_plasma_protein_MCI, check.names = FALSE), file="AD_plasma_protein_MCI.xlsx", row.names=F)



