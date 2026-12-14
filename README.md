# 職業分野チェック表 編集アプリ（共同編集版）

https://asugo1.github.io/shokugyo-check-editor/

職業分野チェック表をブラウザ上で入力・自動集計し、選んだシートをPDFにできるアプリです。
複数の先生が同時に入力でき、入力内容は非公開リポジトリ（asugo1/shokugyo-check-data）に保存されます。

- このページ（公開）には、空のチェック表の形だけが入っています。名前や入力内容は入っていません。
- 開くときにキーを入力します。先生は「kojinn」＋個人シートの番号（例：個人03 → kojinn3）。管理者キーは管理者だけが知っています。
  個人キーでは自分の個人シートだけを表示・編集でき、ほかの先生のシートは入力状況だけが見えます（アプリの中での制限です）。
- 「画面いっぱいに表示」でシートを画面の幅に合わせて大きく表示できます。
- 「◀ 閉じる」でシート一覧とPDF作成の欄を閉じ、「☰ シート一覧」で開けます。
- 作業班別シートでは、表示する作業班を選べます（PDFにも反映）。
- 生活科集計のほかに、B課程集計・訪問集計のシートがあります。
- そのパソコンで初めて使うときだけ「共有キー」（GitHubのアクセスキー）も入力します。
- 入力は自動で保存され、ほかの先生の入力は15秒ごとに自動で反映されます。
- 「このシートの入力を消す」「すべての入力を消す」で入力を消せます。消した内容もデータ側の履歴から戻せます。

## 共有キーの作り方（管理者）

1. https://github.com/settings/personal-access-tokens/new を開く
2. Repository access で「Only select repositories」→ `shokugyo-check-data` だけを選ぶ
3. Permissions → Repository permissions → Contents を「Read and write」にする
4. 作成されたキーを先生に配る（共有キーを知っている人は誰でもデータを読み書きできます）

## 作り直し方

```
bash src/build.sh src/template.xlsx index.html
```

## 使用ライブラリ

ExcelJS（MIT）、HyperFormula（GPLv3）、jsPDF（MIT）、html2canvas（MIT）
