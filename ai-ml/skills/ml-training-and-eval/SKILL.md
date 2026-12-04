---
name: ml-training-and-eval
description: Use when building, debugging, or evaluating classical machine learning or deep learning pipelines (PyTorch, scikit-learn, XGBoost/LightGBM, time-series, tabular, or fine-tuning) to prevent data leakage, select valid splits and metrics, and run reproducible experiments.
---

# ML Training & Evaluation Discipline

Model performance numbers are meaningless if data leaks across splits, metrics mismatch the decision objective, or runs cannot be reproduced.

## 1. Split & Leakage Hygiene (Check First)

- **Match split strategy to data structure:**
  - *IID tabular:* Stratified train/val/test split.
  - *Grouped entities (users, patients, sessions, repos):* `GroupKFold` / group-disjoint split so the same entity never appears in both train and validation/test.
  - *Time series / forecasting:* Strictly chronological walk-forward or expanding-window splits; never random-shuffle future points into training data.
- **Fit transforms on train only:** Compute scalers, imputers, target encoders, PCA, vocabularies, and feature selection exclusively on the training fold inside the pipeline (`sklearn.pipeline.Pipeline`), then `.transform()` validation and test.
- **Audit target leakage:** Check every feature for post-outcome information (timestamps after prediction time, future aggregates, IDs correlated with collection order, or proxy columns created after the label).

## 2. Baseline First, Iterate Disciplined

1. **Sanity baseline:** Start with a fast, transparent baseline (e.g., `DummyClassifier`/persistence baseline for time-series, linear/Ridge or shallow LightGBM for tabular, small frozen backbone for vision/NLP) and verify the end-to-end pipeline runs on a small slice.
2. **One change per experiment:** Vary architecture, features, loss, or hyperparameters one controlled hypothesis at a time and log config, dataset snapshot/hash, git commit, and seed.
3. **Seed & determinism:** Set random seeds across Python, NumPy, and PyTorch (`torch.manual_seed`, deterministic dataloader/worker seeds) and record environment/package versions.

## 3. Choose Metrics That Match the Problem

- **Imbalanced classification:** Never rely on raw accuracy. Report **PR-AUC**, **F1 / F-beta** at an explicit operating threshold chosen on validation (not test), confusion matrix counts, and calibration (**Brier score / ECE**).
- **Regression / Forecasting:** Report **MAE**, **RMSE**, and domain-normalized metrics (e.g., sMAPE/MASE against seasonal naive baseline); inspect residual plots for heteroscedasticity or horizon decay.
- **Touch the test set once:** Tune hyperparameters, thresholds, and model selection strictly on validation/CV folds. Evaluate the held-out test set only as the final unbiased check.

## 4. Training Diagnostics & Error Analysis

- **Watch train vs. validation curves:**
  - High train & val loss → underfitting, bug in loss/normalization/labels, or insufficient capacity.
  - Low train loss & rising val loss → overfitting or leakage; check regularization, early stopping, and data augmentation.
- **Inspect worst errors and slices:** Break down metrics across key slices (rare classes, time windows, cold-start entities, short/long sequences) and manually inspect top false positives/false negatives before tuning hyperparameters further.

## 5. Verification Before Reporting Results

- Confirm zero entity/timestamp overlap between train, validation, and test sets.
- Verify inference reproduces validation results when loading the saved artifact (`model` + `preprocessor`) on raw unpreprocessed inputs.
- Report exact dataset split sizes, metric definitions, baseline comparison, and seed/variance across folds rather than a single lucky run.
