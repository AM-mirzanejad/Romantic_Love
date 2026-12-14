* Encoding: UTF-8.
Passionate Love Scale - 30 (PLS-30)
    
COMPUTE PLS30=PLS_1_10_1 + PLS_1_10_2 + PLS_1_10_3 + PLS_1_10_4 + PLS_1_10_5 + PLS_1_10_6 + 
    PLS_1_10_7 + PLS_1_10_8 + PLS_1_10_9 + PLS_1_10_10 + PLS_11_20_1 + PLS_11_20_2 + PLS_11_20_3 + 
    PLS_11_20_4 + PLS_11_20_5 + PLS_11_20_6 + PLS_11_20_7 + PLS_11_20_8 + PLS_11_20_9 + PLS_11_20_10 + 
    PLS_21_30_1 + PLS_21_30_2 + PLS_21_30_3 + PLS_21_30_4 + PLS_21_30_5 + PLS_21_30_6 + PLS_21_30_7 + 
    PLS_21_30_8 + PLS_21_30_9 + PLS_21_30_10.
EXECUTE.

Passionate Love Scale - 15 (PLS-15)
    
COMPUTE PLS15=PLS_1_10_2 + PLS_1_10_5 + PLS_1_10_6 + PLS_1_10_7 + PLS_1_10_8 + PLS_1_10_10 + 
    PLS_11_20_1 + PLS_11_20_4 + PLS_11_20_5 + PLS_11_20_7 + PLS_11_20_9 + PLS_21_30_2 + PLS_21_30_4 + 
    PLS_21_30_9 + PLS_21_30_10.
EXECUTE.

Amended Hypomanic Checklist - 32 (HCL-32)
    
COMPUTE HCL32=HCL_1_10_1 + HCL_1_10_2 + HCL_1_10_3 + HCL_1_10_4 + HCL_1_10_5 + HCL_1_10_6 + 
    HCL_1_10_7 + HCL_1_10_8 + HCL_1_10_9 + HCL_1_10_10 + HCL_11_20_1 + HCL_11_20_2 + HCL_11_20_3 + 
    HCL_11_20_4 + HCL_11_20_5 + HCL_11_20_6 + HCL_11_20_7 + HCL_11_20_8 + HCL_11_20_9 + HCL_11_20_10 + 
    HCL_21_32_1 + HCL_21_32_2 + HCL_21_32_3 + HCL_21_32_4 + HCL_21_32_5 + HCL_21_32_6 + HCL_21_32_7 + 
    HCL_21_32_8 + HCL_21_32_9 + HCL_21_32_10 + HCL_21_32_11 + HCL_21_32_12 .
EXECUTE.

Commitment subscale of the Trinagular Love Scale - 15
    
COMPUTE TLSCommitment=TLS_Commitment_SF_1 + TLS_Commitment_SF_2 + TLS_Commitment_SF_3 + 
    TLS_Commitment_SF_4 + TLS_Commitment_SF_5.
EXECUTE.

Ten-item Personality Inventory (TIPI) recodes

RECODE TIPI_2 (7=1) (6=2) (5=3) (4=4) (3=5) (2=6) (1=7) INTO TIPI2Recode.
VARIABLE LABELS  TIPI2Recode 'TIPI2Recode'.
EXECUTE.

RECODE TIPI_4 (7=1) (6=2) (5=3) (4=4) (3=5) (2=6) (1=7) INTO TIPI4Recode.
VARIABLE LABELS  TIPI4Recode 'TIPI4Recode'.
EXECUTE.

RECODE TIPI_6 (7=1) (6=2) (5=3) (4=4) (3=5) (2=6) (1=7) INTO TIPI6Recode.
VARIABLE LABELS  TIPI6Recode 'TIPI6Recode'.
EXECUTE.

RECODE TIPI_8 (7=1) (6=2) (5=3) (4=4) (3=5) (2=6) (1=7) INTO TIPI8Recode.
VARIABLE LABELS  TIPI8Recode 'TIPI8Recode'.
EXECUTE.

RECODE TIPI_10 (7=1) (6=2) (5=3) (4=4) (3=5) (2=6) (1=7) INTO TIPI10Recode.
VARIABLE LABELS  TIPI10Recode 'TIPI10Recode'.
EXECUTE.

TIPI scoring
    
Extraversion

COMPUTE Extraversion=(TIPI_1 + TIPI6Recode) / 2.
EXECUTE.

Agreeableness
    
COMPUTE Agreeableness=(TIPI_7 + TIPI2Recode) / 2.
EXECUTE.

Conscientiousness

COMPUTE Conscientiousness=(TIPI_3 + TIPI8Recode) / 2.
EXECUTE.

Neuroticisim
    
COMPUTE Neuroticism=(TIPI_9 + TIPI4Recode) / 2.
EXECUTE.

Openness
    
COMPUTE Openness=(TIPI_5 + TIPI10Recode) / 2.
EXECUTE.

Asessment of Quality of Life 0 4D (AQOL-4D)

COMPUTE AQOL4D=AQOL4D_1 + AQOL4D_2 + AQOL4D_3 + AQOL4D_4 + AQOL4D_5 + AQOL4D_6 + AQOL4D_7 + 
    AQOL4D_8 + AQOL4D_9 + AQOL4D_10 + AQOL4D_11 + AQOL4D_12.
EXECUTE.

Behavioral Activation System Sensitivity to  A loved One (BAS-SLO) recode
    
BAS-SLO Reward Recode

RECODE Amended_BAS_Reward_1 (4=1) (3=2) (2=3) (1=4) INTO Reward1Recode.
VARIABLE LABELS  Reward1Recode 'Reward1Recode'.
EXECUTE.

RECODE Amended_BAS_Reward_2 (4=1) (3=2) (2=3) (1=4) INTO Reward2Recode.
VARIABLE LABELS  Reward2Recode 'Reward2Recode'.
EXECUTE.

RECODE Amended_BAS_Reward_3 (4=1) (3=2) (2=3) (1=4) INTO Reward3Recode.
VARIABLE LABELS  Reward3Recode 'Reward3Recode'.
EXECUTE.

RECODE Amended_BAS_Reward_4 (4=1) (3=2) (2=3) (1=4) INTO Reward4Recode.
VARIABLE LABELS  Reward4Recode 'Reward4Recode'.
EXECUTE.

RECODE Amended_BAS_Reward_5 (4=1) (3=2) (2=3) (1=4) INTO Reward5Recode.
VARIABLE LABELS  Reward5Recode 'Reward5Recode'.
EXECUTE.

BAS-SLO Drive Recode
    
RECODE Amended_BAS_Drive_1 (4=1) (3=2) (2=3) (1=4) INTO Drive1Recode.
VARIABLE LABELS  Drive1Recode 'Drive1Recode'.
EXECUTE.


RECODE Amended_BAS_Drive_2 (4=1) (3=2) (2=3) (1=4) INTO Drive2Recode.
VARIABLE LABELS  Drive2Recode 'Drive2Recode'.
EXECUTE.


RECODE Amended_BAS_Drive_3 (4=1) (3=2) (2=3) (1=4) INTO Drive3Recode.
VARIABLE LABELS  Drive3Recode 'Drive3Recode'.
EXECUTE.


RECODE Amended_BAS_Drive_4 (4=1) (3=2) (2=3) (1=4) INTO Drive4Recode.
VARIABLE LABELS  Drive4Recode 'Drive4Recode'.
EXECUTE.

BAS-SLO Fun Recode

RECODE Amended_BAS_Fun_1 (4=1) (3=2) (2=3) (1=4) INTO Fun1Recode.
VARIABLE LABELS  Fun1Recode 'Fun1Recode'.
EXECUTE.


RECODE Amended_BAS_Fun_2 (4=1) (3=2) (2=3) (1=4) INTO Fun2Recode.
VARIABLE LABELS  Fun2Recode 'Fun2Recode'.
EXECUTE.


RECODE Amended_BAS_Fun_3 (4=1) (3=2) (2=3) (1=4) INTO Fun3Recode.
VARIABLE LABELS  Fun3Recode 'Fun3Recode'.
EXECUTE.


RECODE Amended_BAS_Fun_4 (4=1) (3=2) (2=3) (1=4) INTO Fun4Recode.
VARIABLE LABELS  Fun4Recode 'Fun4Recode'.
EXECUTE.


BAS-SLO Subscales

COMPUTE BASSLODrive=Drive1Recode + Drive2Recode + Drive3Recode + Drive4Recode.
EXECUTE.

COMPUTE BASSLOReward=Reward1Recode + Reward2Recode + Reward3Recode + Reward4Recode.
EXECUTE.

COMPUTE BASSLOFun=Fun1Recode + Fun2Recode + Fun4Recode.
EXECUTE.

Gender Inequality Index - United Nations Development Program. (2022). Human Development Report 2021-22: Uncertain times, unsettled lives: Shaping our future in a transforming world. Retrieved from New York: https://hdr.undp.org/content/human-development-report-2021-22

RECODE Country (9=.073) (10=.053) (17=.048) (31=.069) (35=.187) (45=.12) (48=.013) (57=.1) (60=.033) (61=.083) 
    (65=.073) (67=.119) (76=.221) (82=.074) (83=.083) (84=.056) (86=.083) (94=.151) (101=.044) 
    (111=.309) (122=.025) (123=.088) (128=.016) (137=.109) (138=.067) (157=.071) (158=.071) (161=.405) (162=.067) 
    (163=.057) (168=.023) (169=.018) (185=.098) (187=.179) INTO CountryGII.
VARIABLE LABELS  CountryGII 'CountryGII'.
EXECUTE.

Sex Ratio - United Nations Department of Eocnonic and Soocial Affairs Population Division. (2022). World Population Prospects 2022, Online Edition.

RECODE Country (9=100.9) (10=102.9) (17=102.4) (31=102.8) (35=102.1) (45=106.2) (48=102.9) (57=107.2) (60=105.9) (61=98.7) 
    (65=105.5) (67=102.3) (76=104.7) (82=98.5) (83=102.5) (84=103) (86=103.7) (94=104) (101=104.1) 
    (46=95.9) (111=95.9) (128=105.5) (122=101.9) (123=100.9) (137=102.8) (138=96.1) (158=112.6) (161=101.5) 
    (162=108.4) (163=102) (168=106.5) (169=103.1) (185=101.4) (187=102.4) INTO SexRatio.
VARIABLE LABELS  SexRatio 'SexRatio'.
EXECUTE.
