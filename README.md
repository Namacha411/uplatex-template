# uplatex-template

Windows 上で、グローバルに TeX をインストールせずに upLaTeX の論文を書くためのテンプレートです。
TeX 環境（[TinyTeX](https://github.com/rstudio/tinytex-releases)）は [mise](https://mise.jdx.dev/) でプロジェクト単位に管理します。

- エンジン: upLaTeX → dvipdfmx（latexmk）

## 必要なもの

- Windows
- [mise](https://mise.jdx.dev/)
- （任意）PDF ビューア: SyncTeX と自動リロードに対応した [SumatraPDF](https://www.sumatrapdfreader.org/)
- （任意）図の生成: [uv](https://docs.astral.sh/uv/)

## セットアップ

GitHub の **Use this template** で新しいリポジトリを作り、clone してから:

```powershell
mise trust
mise install      # TinyTeX を mise のディレクトリに展開
mise run setup    # upLaTeX・日本語フォント・BibTeX スタイルを追加
```

## ビルド

```powershell
mise run build    # = latexmk main.tex → build/main.pdf
mise run clean    # 中間ファイルを削除
```

## ディレクトリ構成

```
.
├─ main.tex        文書の本体（章は \include で読み込む）
├─ chapters/       章ごとの .tex
├─ figures/        論文に載せる図（PDF / PNG / JPG）
├─ scripts/        図を生成するスクリプト（uv run scripts/plot.py）
├─ template/       学会などから配布された .cls / .sty / .bst を置く
├─ refs.bib        参考文献
├─ .latexmkrc      ビルド設定
├─ mise.toml       TinyTeX のバージョンとタスク
└─ build/          ビルド出力（git 管理外）
```

### 図

- `\graphicspath{{figures/}}` を設定済みなので `\includegraphics{example}` のようにファイル名だけで参照できます。

### 参考文献

- `junsrt` は natbib の著者名引用（`\citet`）に対応していません。番号引用（`\cite`）を使うか、natbib 対応のスタイルに変えてください。

### 配布テンプレート（template/）

国内学会のテンプレートは pLaTeX 前提のことが多いです。その場合は `.latexmkrc` の `$latex` を `platex`、`$bibtex` を `pbibtex` に変えてください。

## 注意

- TinyTeX のパッケージ取得元は既定で TinyTeX 作者のミラーです。CTAN を使いたい場合は `tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet` を実行してください。

## License

MIT
