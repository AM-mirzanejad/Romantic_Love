# Romantic Love & Sleep: Predicting Self-Reported Need for Less Sleep

[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-ML%20Pipeline-F7931E?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)
[![Jupyter](https://img.shields.io/badge/Jupyter-4%20Notebooks-F37626?logo=jupyter&logoColor=white)](notebooks/)
[![Holdout AUC](https://img.shields.io/badge/ExtraTrees%20AUC-0.6695-6D28D9)](results/figures/fig6_task4_roc_comparison.png)
[![Sensitivity](https://img.shields.io/badge/Youden%20Sensitivity-88.14%25-059669)](results/figures/fig7_youden_and_feature_importance.png)

Can psychometric and demographic data alone predict whether young adults in the early stages of romantic love experience a **self-reported need for less sleep** (`HCL_1_10_1`)?

This repository contains the complete data mining pipeline, Jupyter notebooks, evaluation reports, literature review, and interactive HTML presentation built on the **Romantic Love Survey 2022** dataset. Our work is inspired by:

> Bode, A., Kowal, M., Kuula, L., & Kavanagh, P. S. (2024). *Predictors of Self-reported Need for Less Sleep Among Partnered Young Adults in the First Two Years of Romantic Love*.

Rather than throwing dozens of correlated variables into black-box models, we focused on **statistical rigor**: eliminating target leakage, maintaining an Events-Per-Variable ratio above 10 (`EPV = 10.55`), isolating hyperparameter tuning strictly inside training folds, and solving the clinical **Accuracy Paradox** via Youden's J threshold calibration.

---

## Team Members & Responsibilities

The project is structured into four sequential stages, each with its own reproducible notebook, PDF report, and presentation segment:

| Member | Notebook | Slides | Core Contribution |
| :--- | :--- | :---: | :--- |
| **Amirali Darvishi** | [`01_Data_Preprocessing_EDA.ipynb`](notebooks/01_Data_Preprocessing_EDA.ipynb) | 1–3 | Cohort filtering (`1,556 → 810` partnered young adults; `24.2%` positive class), target-leakage prevention, selection of `13` pre-experimental features (`EPV = 10.55`), and clean cohort export. |
| **Melika Yazdanpanah** | [`02_Task1_Resampling_CV.ipynb`](notebooks/02_Task1_Resampling_CV.ipynb) | 4–5 | Leak-free `GridSearchCV` isolation inside training splits, comparing `70/30 Stratified Holdout` (across 20 random seeds: `0.594–0.720`) against `Nested Stratified 10-Fold CV`. |
| **Houra Bahmani** | [`03_Task2_Overfitting_Task3_Metrics.ipynb`](notebooks/03_Task2_Overfitting_Task3_Metrics.ipynb) | 6–8 | Decision Tree depth-sweep analysis (`depth = 1..20`, exposing a `35.56%` generalization gap at `d = 20`) and uncovering the **Accuracy Paradox** at the default `0.50` threshold (`75.72%` accuracy with `0%` sensitivity). |
| **Amirhossein Mirzanejad** | [`04_Task4_ROC_Comparison_Summary.ipynb`](notebooks/04_Task4_ROC_Comparison_Summary.ipynb) | 9–11 | Head-to-head ROC/AUC comparison of `ExtraTrees` vs. `Decision Tree`, train-only **Youden threshold** calibration (`θ = 0.215`), Gini & Permutation feature importance, and final synthesis. |

---

## Key Results at a Glance

We evaluated two tuned tree-based classifiers (`GridSearchCV` fit exclusively on training data):
- **Decision Tree:** `criterion='gini'`, `max_depth=3`, `min_samples_leaf=20`
- **ExtraTrees:** `n_estimators=200`, `max_depth=5`, `min_samples_leaf=10`

| Model | Holdout ROC-AUC (`n = 243`) | Nested 10-Fold CV AUC (`n = 810`) | Default Threshold (`0.50`) | Youden Threshold (`0.215`) |
| :--- | :---: | :---: | :--- | :--- |
| **Decision Tree** | `0.5877` | `0.5913 ± 0.0531` | Acc `75.72%` \| Sens `0.0%` | — |
| **ExtraTrees** | **`0.6695`** (`+8.2%`) | **`0.6576 ± 0.0660`** | Acc `75.72%` \| Sens `0.0%` | **Sens `88.14%` (52/59)** \| F1 `42.80%` |

### Why Youden's Threshold (`θ = 0.215`) Mattered
Because the positive class makes up `24.2%` of the cohort and regularized `ExtraTrees` averages 200 shallow trees, predicted test probabilities are compressed below `0.347`. At the naive `0.50` cutoff, **0 out of 59** affected individuals were detected. Calibrating Youden's J index (`J = Sensitivity + Specificity - 1`) strictly on the 567 training samples yielded `θ = 0.215`, lifting test sensitivity from **`0.0%` to `88.14%`** (detecting 52 of 59 cases) with zero data leakage.

---

## Visual Highlights

| ROC Comparison (`ExtraTrees` vs. `Decision Tree`) | Youden Calibration & Feature Importance |
| :---: | :---: |
| ![ROC Comparison](results/figures/fig6_task4_roc_comparison.png) | ![Youden and Feature Importance](results/figures/fig7_youden_and_feature_importance.png) |

<details>
<summary><b>Click to view Overfitting Depth Sweep &amp; Confusion Matrices</b></summary>
<br>

| Decision Tree Overfitting Sweep (`depth = 1..20`) | Confusion Matrices & Accuracy Paradox |
| :---: | :---: |
| ![Overfitting Sweep](results/figures/fig4_task2_overfitting_depth_sweep.png) | ![Confusion Matrices](results/figures/fig5_task3_confusion_matrices.png) |

</details>

---

## Interactive Presentation

The repository includes a self-contained, offline interactive presentation in [`presentation/SleepLove_AI_Presentation.html`](presentation/SleepLove_AI_Presentation.html), featuring a live simulator backed by the actual 200-tree `ExtraTrees` model.

Simply open the file in any modern browser and use:
- **`←` / `→`**: Navigate slides
- **`N`**: Toggle live speaker notes
- **`T`**: Open the team timeline & handover map

---

## Repository Structure

```text
Romantic_Love/
├── notebooks/                  # 4 numbered Jupyter notebooks (01_EDA → 04_ROC_Summary)
├── presentation/               # Interactive HTML presentation (SleepLove_AI_Presentation.html)
├── reports/                    # Member PDFs, 0-to-100 walkthrough, and full speaker script
├── data/
│   ├── raw/                    # Romantic Love Survey 2022 (.sav, .sps, survey docs)
│   └── processed/              # Clean 810-row cohort (sleep_cohort_clean.csv)
├── results/
│   ├── figures/                # All 8 publication-ready charts (fig1–fig8)
│   └── metrics/                # JSON summaries for each pipeline stage
├── literature/
│   ├── papers/                 # 10 original English reference papers
│   ├── translations_fa/        # Persian translations of the reference papers
│   ├── critiques_fa/           # Methodology critiques and comparisons
│   └── summaries_fa/           # Literature index and 10-paper comparison table
├── study_guides_fa/            # Presentation prep & Q&A notes
└── requirements.txt            # Python dependencies
```

<details>
<summary><b>Quick Start: Reproduce the Pipeline Locally</b></summary>

```bash
git clone git@github.com:AM-mirzanejad/Romantic_Love.git
cd Romantic_Love

python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

jupyter notebook notebooks/
```

Run the notebooks in order from `01_Data_Preprocessing_EDA.ipynb` through `04_Task4_ROC_Comparison_Summary.ipynb`.

</details>
