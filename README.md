# ML_11.02
# 乳癌良性與惡性分類（LDA / QDA / Linear SVM / RBF SVM）

以 UCI Breast Cancer Wisconsin Diagnostic（WDBC）資料集建立二元分類模型，比較線性與非線性判別分析及支援向量機在防資料洩漏切分與 PCA 降維下的表現[cite: 5, 6, 8]。

## 資料與前處理
* 樣本規模：569 筆（良性 B 357 筆、惡性 M 212 筆），30 項細胞核影像量化特徵[cite: 6]
* 切分與防洩漏：80/20 分層抽樣（訓練 454 筆、測試 115 筆），中位數填補與 PCA（前 5 個主成分 `PC1`–`PC5`）皆僅以訓練集估計並投影至測試集[cite: 5, 8]

## 檔案結構
* `00_get_real_data.R`：下載並整理 UCI WDBC 原始資料至 `data/real_data.csv`[cite: 4]
* `01_analysis_LDA_QDA_SVM.R`：執行前處理、建模、指標計算與輸出圖表／報表至 `results/`[cite: 5]
* `期中作業.pdf`：完整分析報告與思考題解答[cite: 6, 10]

## 測試集效能比較（115 筆）
| Method | Accuracy | Sensitivity | Specificity | Precision | F1 | Balanced Accuracy |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| LDA | 0.983 | 0.953 | 1.000 | 1.000 | 0.976 | 0.977 |
| QDA | 0.983 | 0.977 | 0.986 | 0.977 | 0.977 | 0.981 |
| SVM_Linear | 0.983 | 0.977 | 0.986 | 0.977 | 0.977 | 0.981 |
| SVM_RBF | 0.983 | 0.953 | 1.000 | 1.000 | 0.976 | 0.977 |

[cite: 9]

## 關鍵重點
* 四種模型整體準確率皆達 0.983；於 PCA 降維後，QDA 與 Linear SVM 取得較高 Sensitivity（0.977，FN = 1），降低漏診風險[cite: 5, 8, 9, 10]。
* 輸出產物：`results/model_metrics.csv`、`results/test_predictions.csv`、`results/analysis_report.txt`、`results/pca_plot.png`、`results/metric_comparison.png`[cite: 5]。
* 聲明：屬課程教學示例，不作臨床診斷使用[cite: 5]。
