## 完了

* Flutter（Web）プロジェクトの初期化（パッケージ名 `filetranslate`）
* 翻訳ロジック（内蔵辞書での日⇔英・自動判定：純粋ロジック）
* ファイル入出力（.txt 読み込み／結果のダウンロード：Web、条件付きインポート）
* 画面（ファイル選択・向き指定・行ごと翻訳＋進捗バー・原文/結果の2画面・保存）
* テキスト直接貼り付けにも対応
* `flutter analyze` クリア / テスト合格（widget＋ロジック）/ Webビルド成功

## 作業中

* 動作確認・調整

## 未着手

### Phase 4: ブラッシュアップ
* [ ] 本格的な翻訳API連携（要：外部ライブラリ／APIキー。要相談）
* [ ] 辞書の拡充
* [ ] .csv / .md など他形式や文字コードの扱い
* [ ] ドラッグ&ドロップでのファイル投入
* [ ] Web版としての最適化

## メモ
* 起動: `run.bat` をダブルクリック（または `flutter run -d chrome`）
* 制限: 外部APIを使わない方針のため内蔵辞書による簡易翻訳（辞書にない語はそのまま）
* 主要コード:
  * `lib/main.dart` … 入口・テーマ
  * `lib/tool/translator.dart` … 翻訳処理・辞書（純粋ロジック）
  * `lib/tool/file_io.dart` / `file_io_web.dart` / `file_io_stub.dart` … ファイル読み書き（環境で切替）
  * `lib/tool/translate_screen.dart` … 画面（選択・翻訳・進捗・保存）
* テスト:
  * `test/widget_test.dart` … 入力→翻訳→結果表示
  * `test/translator_test.dart` … 翻訳ロジック
