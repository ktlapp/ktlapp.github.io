# ktlapp App 網站

ktlapp 的 iOS App 公開網站：每款 App 的簡介、隱私權政策與支援頁。純靜態 HTML + 一支 CSS，沒有框架、建置步驟、外部字型或追蹤碼，用 GitHub Pages 直接發布。

網址：<https://ktlapp.github.io/>

## 目錄結構

```
.
├── index.html                 首頁（App 列表）
├── 404.html                   找不到頁面（樣式內嵌）
├── style.css                  全站共用樣式（自動淺色／深色）
├── .nojekyll                  讓 GitHub Pages 原樣發布，不經過 Jekyll
├── snapdictate/               拍照考單字 SnapDictate
│   ├── index.html             簡介
│   ├── icon.png               App 圖示（256×256）
│   ├── privacy/index.html     隱私權政策（中英）
│   └── support/index.html     支援與常見問題（中英）
└── tools/
    └── set-email.sh           一次替換全站聯絡信箱
```

站內連結一律用相對路徑，所以不管放在哪個網址底下都能運作。

## App Store Connect 要填的網址

| App | 欄位 | 網址 |
|---|---|---|
| 拍照考單字 | 隱私權政策網址 | `https://ktlapp.github.io/snapdictate/privacy/` |
| 拍照考單字 | 支援網址 | `https://ktlapp.github.io/snapdictate/support/` |

## 新增下一款 App

以 App 的英文名稱小寫當資料夾名稱（例如 `nextapp`）：

1. 複製現有 App 的資料夾當範本：`cp -R snapdictate nextapp`
2. 換掉 `nextapp/icon.png`（256×256 PNG，可以從 1024 的 App Icon 縮圖：`sips -Z 256 原圖.png --out nextapp/icon.png`）。
3. 修改 `nextapp/index.html`、`nextapp/privacy/index.html`、`nextapp/support/index.html` 的標題與內容。隱私權政策請照該 App 定稿的政策原文貼上，不要自己增減承諾。
4. 在首頁 `index.html` 的 `<ul class="app-list">` 裡複製一個 `<li class="app-card">`，改成新 App 的名稱、副標題、圖示與連結。
5. 本機預覽（見下方），確認每頁連結都正常。
6. App Store Connect 填：`https://ktlapp.github.io/nextapp/privacy/` 與 `https://ktlapp.github.io/nextapp/support/`。

App 上架後，可以在該 App 的簡介頁加上 App Store 下載連結。

## 換聯絡信箱

```sh
tools/set-email.sh 新信箱
```

腳本會檢查信箱格式，自動找出網站目前使用的信箱（全站必須只有一個），把所有頁面與本說明一起換掉，最後確認沒有殘留舊信箱。

## 本機預覽

```sh
python3 -m http.server 8000
```

然後用瀏覽器打開 <http://localhost:8000/>。

## 發布到 GitHub Pages

1. 在 GitHub 用 `ktlapp` 帳號建立一個**公開**的 repository，名稱必須是 `ktlapp.github.io`，不要勾選自動產生 README。
2. 在這個資料夾裡提交並推送：
   ```sh
   git add -A
   git commit -m "Initial site"
   git remote add origin <新 repository 的網址>
   git push -u origin main
   ```
3. 到 repository 的 **Settings → Pages**：Source 選 **Deploy from a branch**，Branch 選 `main`、資料夾選 `/ (root)`，按 Save。
4. 等一兩分鐘，打開 <https://ktlapp.github.io/> 以及上面兩個 App Store Connect 網址確認可以瀏覽，再填進 App Store Connect。

之後每次修改內容，只要 commit 並 push 到 `main`，GitHub Pages 就會自動更新。

## 聯絡

<ktlapp.pro@gmail.com>
