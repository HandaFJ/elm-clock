# Elm Clock

関数型言語 **Elm** を用いて構築したシンプルなWebサイト（デジタル時計＆タイムゾーン表示）です。  
ビルドした静的HTMLを GitHub Pages で公開しています。

## 技術スタック

- **Language:** Elm 0.19
- **Hosting:** GitHub Pages

## ビルド方法

Elmのコンパイラを使用し、単一のHTMLファイルとして `docs/` 配下に出力します。

```bash
elm make src/Main.elm --optimize --output=docs/index.html
```

## ディレクトリ構成

- `src/Main.elm` - アプリケーションのソースコード
- `docs/index.html` - 公開用のビルド済みファイル
- `elm.json` - 依存パッケージ管理ファイル
