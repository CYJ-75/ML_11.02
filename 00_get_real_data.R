# 真實公開資料載入／下載，與隨附合成示範 CSV 分開。
# 本程式需要網路；只有成功才會建立 real_data.csv。

# 乳癌真實資料已完整隨附在 data/wdbc.csv。
# 本檔僅提供再下載原始 UCI 記錄的示範，網路不通時可直接用隨附資料。

# [1] 設定原始資料來源 URL
url <- "https://archive.ics.uci.edu/ml/machine-learning-databases/breast-cancer-wisconsin/wdbc.data"
# 嘗試從網路讀取 UCI 原始 CSV 資料
raw <- read.csv(url,header=FALSE,stringsAsFactors=FALSE)
# [2] 定義 30 個細胞核影像量化特徵與 Class 欄位名稱
cols <- c("Class",paste0(rep(c("radius","texture","perimeter","area",
   "smoothness","compactness","concavity","concave_points","symmetry",
   "fractal_dimension"),3),"_",rep(c("mean","se","worst"),each=10)))
# [3] 賦予欄位名稱並移除不參與建模的 ID 欄位
names(raw) <- c("ID", "Class",cols[-1])
raw <- raw[,setdiff(names(raw),"ID")]
# [4] 建立 data 資料夾並將處理好的真實資料寫入 real_data.csv
dir.create("data",showWarnings=FALSE)
write.csv(raw,"data/real_data.csv",row.names=FALSE,fileEncoding="UTF-8")
# [5] 於終端機印出完成訊息與資料筆數
cat("已儲存真實乳癌資料：",nrow(raw),"筆。\n")
