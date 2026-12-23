# My Vocabulary

JSONから英語・日本語の単語カードを作成する個人用Webアプリ。

対応: cards / items / words / chunks または配列。`english`/`japanese`、`word`/`meaning`、`front`/`back` など。

端末保存はlocalStorage。クラウド同期はSupabase Auth（メール・パスワード）と所有者限定RLSを使用します。公開可能なキーのみクライアントに含めます。同期は明示的な操作で行います。既存のMy Chunk Readerテーブルは利用しません。

ローカル実行: `python -m http.server 8000`。

