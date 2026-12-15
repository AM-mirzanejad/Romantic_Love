<div align="center">

# Romantic Love & Sleep
### Predicting Self-Reported Need for Less Sleep (`HCL_1_10_1`) in Early-Stage Romantic Love

[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-ML%20Pipeline-F7931E?style=for-the-badge&logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)
[![Jupyter](https://img.shields.io/badge/Jupyter-4%20Notebooks-F37626?style=for-the-badge&logo=jupyter&logoColor=white)](notebooks/)
[![License: MIT](https://img.shields.io/badge/License-MIT-0EA5E9?style=for-the-badge)](LICENSE)

[![Holdout ROC-AUC](https://img.shields.io/badge/ExtraTrees%20Holdout%20AUC-0.6695-6D28D9?style=flat-square)](results/figures/fig6_task4_roc_comparison.png)
[![Nested 10-Fold CV](https://img.shields.io/badge/Nested%2010--Fold%20CV-0.6576%20%C2%B1%200.066-7C3AED?style=flat-square)](results/figures/fig3_task1_resampling_variance.png)
[![Youden Sensitivity](https://img.shields.io/badge/Youden%20Sensitivity-88.14%25%20(52%2F59)-059669?style=flat-square)](results/figures/fig7_youden_and_feature_importance.png)
[![Cohort](https://img.shields.io/badge/Filtered%20Cohort-810%20Adults-2563EB?style=flat-square)](data/processed/sleep_cohort_clean.csv)

[Overview](#overview) • [Pipeline Architecture](#pipeline-architecture) • [Key Results](#key-results) • [Visual Gallery](#visual-gallery) • [Interactive Presentation](#interactive-presentation) • [Team](#team--contributors) • [Quick Start](#quick-start)

</div>

---

## Overview

Falling in love often comes with bursts of energy, elevated mood, and a reduced perceived need for sleep. Using the **Romantic Love Survey 2022** dataset, this project investigates whether psychometric and demographic self-reports alone can identify young adults in the first two years of romantic love who report needing less sleep (`HCL_1_10_1`).

Our methodology is grounded in:
> Bode, A., Kowal, M., Kuula, L., & Kavanagh, P. S. (2024). *Predictors of Self-reported Need for Less Sleep Among Partnered Young Adults in the First Two Years of Romantic Love*.

Instead of chasing inflated accuracy with leaky features or over-parameterized black boxes, we prioritized **clinical and statistical integrity**:
- **Zero target leakage:** Removed target-proxy items and locked all preprocessing, tuning, and threshold calibration strictly inside training data.
- **Controlled dimensionality:** Selected `13` pre-experimental psychometric & demographic features, maintaining an Events-Per-Variable ratio of **`EPV = 10.55 ≥ 10`**.
- **Honest clinical evaluation:** Exposed the **Accuracy Paradox** at the naive `0.50` threshold (`75.72%` accuracy with `0%` sensitivity) and resolved it using train-only **Youden's J threshold** calibration (`θ = 0.215`).

---

## Pipeline Architecture

```mermaid
flowchart LR
    A["Raw Survey Data<br/>n = 1,556"] --> B["Cohort Filtering &<br/>Leakage Removal<br/>n = 810 (24.2% Pos)"]
    B --> C["13 Pre-Experimental<br/>Features<br/>EPV = 10.55"]
    C --> D1["Holdout 70/30 Stratified<br/>567 Train / 243 Test"]
    C --> D2["Nested Stratified<br/>10-Fold CV (810)"]
    D1 --> E["Train-Only GridSearchCV<br/>Decision Tree vs ExtraTrees"]
    D2 --> E
    E --> F["Youden Calibration<br/>(Train Only: θ = 0.215)"]
    F --> G["Test Evaluation<br/>AUC = 0.6695 | Sens = 88.14%"]
```

---

## Key Results

Both classifiers were tuned via `GridSearchCV` strictly inside the training splits:
- **Decision Tree:** `criterion='gini'`, `max_depth=3`, `min_samples_leaf=20`
- **ExtraTrees:** `n_estimators=200`, `max_depth=5`, `min_samples_leaf=10`

| Model | Holdout ROC-AUC (`n = 243`) | Nested 10-Fold CV AUC (`n = 810`) | Default Cutoff (`0.50`) | Youden Cutoff (`θ = 0.215`) |
| :--- | :---: | :---: | :--- | :--- |
| **Decision Tree** | `0.5877` | `0.5913 ± 0.0531` | Acc `75.72%` \| Sens `0.0%` \| F1 `0.0%` | — |
| **ExtraTrees** | **`0.6695`** (`+8.2%`) | **`0.6576 ± 0.0660`** | Acc `75.72%` \| Sens `0.0%` \| F1 `0.0%` | **Sens `88.14%` (52/59)** \| F1 `42.80%` |

### Why ExtraTrees & Youden Calibration Worked Together
1. **Variance reduction on noisy self-reports:** Questionnaire data carries substantial human noise. By averaging `200` shallow trees (`max_depth=5`) with randomized split thresholds, `ExtraTrees` avoids memorizing noise and outperforms a single tuned Decision Tree by **`+8.2%` Holdout AUC**.
2. **Solving the Accuracy Paradox:** Because positive cases are `24.2%` of the sample and ensemble averaging compresses predicted probabilities below `0.347`, the default `0.50` threshold misses **all 59** positive test cases. Optimizing Youden's J index (`J = Sensitivity + Specificity - 1`) exclusively on the 567 training samples gives `θ = 0.215`, lifting test sensitivity from **`0.0%` to `88.14%`** (`52/59` detected).
3. **Top predictive signal:** `HCL_1_10_2` (*feeling more energetic and active after falling in love*) ranks #1 in both Gini (`0.415`) and Permutation Importance (`0.1081`), aligning with hypomanic activation theory.

---

## Visual Gallery

| ROC Comparison (`ExtraTrees` vs. `Decision Tree`) | Youden Calibration & Feature Importance |
| :---: | :---: |
| ![ROC Comparison](results/figures/fig6_task4_roc_comparison.png) | ![Youden & Feature Importance](results/figures/fig7_youden_and_feature_importance.png) |

<details>
<summary><b>Stage 1 — Cohort Filtering & Exploratory Data Analysis (fig1 & fig2)</b></summary>
<br>

| Cohort Funnel & Target Balance | Feature Distributions & Correlations |
| :---: | :---: |
| ![Cohort Funnel](results/figures/fig1_cohort_funnel_and_target.png) | ![Feature Distributions](results/figures/fig2_feature_distributions_and_corr.png) |

</details>

<details>
<summary><b>Stage 2 & 3 — Resampling Variance, Overfitting Sweep & Confusion Matrices (fig3–fig5)</b></summary>
<br>

| Holdout Seed Variance vs. 10-Fold CV | Decision Tree Depth Sweep (`d = 1..20`) |
| :---: | :---: |
| ![Resampling Variance](results/figures/fig3_task1_resampling_variance.png) | ![Overfitting Sweep](results/figures/fig4_task2_overfitting_depth_sweep.png) |

| Confusion Matrices & Accuracy Paradox (`θ = 0.50`) | GridSearchCV Hyperparameter Tuning |
| :---: | :---: |
| ![Confusion Matrices](results/figures/fig5_task3_confusion_matrices.png) | ![GridSearch Tuning](results/figures/fig8_gridsearch_tuning.png) |

</details>

---

## Interactive Presentation

This repository ships with a standalone, offline-ready interactive presentation in [`presentation/SleepLove_AI_Presentation.html`](presentation/SleepLove_AI_Presentation.html), featuring an embedded **live risk simulator** powered by the actual 200-tree `ExtraTrees` model.

- **Local preview:** Open [`presentation/SleepLove_AI_Presentation.html`](presentation/SleepLove_AI_Presentation.html) in any modern browser.
- **GitHub Pages:** Once GitHub Pages is enabled on `main` (root), the presentation is live at `https://am-mirzanejad.github.io/Romantic_Love/`.
- **Shortcuts:** `←` / `→` to navigate slides • `N` for live speaker notes • `T` for the team handover timeline.

---

## Team & Contributors

| Member | Notebook | Report | Slides | Core Contribution |
| :--- | :--- | :--- | :---: | :--- |
| **Amirali Darvishi** ([@amirali-darvishi](https://github.com/amirali-darvishi)) | [`01_Data_Preprocessing_EDA.ipynb`](notebooks/01_Data_Preprocessing_EDA.ipynb) | [PDF](reports/01_Data_Preprocessing_EDA.pdf) | 1–3 | Cohort filtering (`1,556 → 810`), leakage elimination, `13`-feature selection (`EPV = 10.55`). |
| **Melika Yazdanpanah** ([@melikayazdanpanah](https://github.com/melikayazdanpanah)) | [`02_Task1_Resampling_CV.ipynb`](notebooks/02_Task1_Resampling_CV.ipynb) | [PDF](reports/02_Task1_Resampling_CV.pdf) | 4–5 | Leak-free `GridSearchCV` isolation, 20-seed Holdout stability vs. `Nested Stratified 10-Fold CV`. |
| **Houra Bahmani** ([@h-bahmani](https://github.com/h-bahmani)) | [`03_Task2_Overfitting_Task3_Metrics.ipynb`](notebooks/03_Task2_Overfitting_Task3_Metrics.ipynb) | [PDF](reports/03_Task2_Overfitting_Task3_Metrics.pdf) | 6–8 | Decision Tree depth sweep (`d = 1..20`, `35.56%` gap) and Accuracy Paradox analysis (`75.72%` Acc / `0%` Sens). |
| **Amirhossein Mirzanejad** ([@AM-mirzanejad](https://github.com/AM-mirzanejad)) | [`04_Task4_ROC_Comparison_Summary.ipynb`](notebooks/04_Task4_ROC_Comparison_Summary.ipynb) | [PDF](reports/04_Task4_ROC_Comparison_Summary.pdf) | 9–11 | ROC/AUC comparison (`ExtraTrees` vs. `DT`), train-only Youden calibration (`θ = 0.215`), feature importance & synthesis. |

Interested in contributing or updating a section? See [`CONTRIBUTING.md`](CONTRIBUTING.md).

---

## Repository Structure

```text
Romantic_Love/
├── index.html                  # GitHub Pages entry point → interactive presentation
├── notebooks/                  # 4 sequential Jupyter notebooks (01_EDA → 04_ROC_Summary)
├── presentation/               # Interactive HTML presentation (SleepLove_AI_Presentation.html)
├── reports/                    # Member PDFs, 0-to-100 walkthrough, and full speaker script
├── data/
│   ├── raw/                    # Romantic Love Survey 2022 (.sav, .sps, survey documentation)
│   └── processed/              # Clean 810-row cohort (sleep_cohort_clean.csv)
├── results/
│   ├── figures/                # All 8 publication-ready figures (fig1–fig8)
│   └── metrics/                # Stage-by-stage JSON metric summaries
├── literature/
│   ├── papers/                 # 10 original English reference papers
│   ├── translations_fa/        # Persian translations of the reference papers
│   ├── critiques_fa/           # Methodological critiques and analyses
│   └── summaries_fa/           # Literature index and 10-paper comparative review
├── study_guides_fa/            # Presentation preparation & Q&A notes
├── CONTRIBUTING.md             # Collaborator workflow guide
├── LICENSE                     # MIT License
└── requirements.txt            # Python dependencies
```

---

## Quick Start

```bash
git clone git@github.com:AM-mirzanejad/Romantic_Love.git
cd Romantic_Love

python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

jupyter notebook notebooks/
```

Execute the notebooks sequentially from `01_Data_Preprocessing_EDA.ipynb` through `04_Task4_ROC_Comparison_Summary.ipynb`.
