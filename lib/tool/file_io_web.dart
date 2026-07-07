// =============================================================
// file_io_web.dart
// Web版：ブラウザのファイル選択ダイアログでテキストを読み込み、
// 翻訳結果を .txt としてダウンロードします。
// dart:html はSDK同梱のため外部ライブラリではありません。
// =============================================================

// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:async';
import 'dart:html' as html;

// 読み込んだファイル（名前と中身）
class PickedTextFile {
  final String name;
  final String content;
  const PickedTextFile(this.name, this.content);
}

// テキストファイルを選んで読み込む
Future<PickedTextFile?> pickTextFile() async {
  final input = html.FileUploadInputElement()..accept = '.txt,text/plain';
  input.click(); // ファイル選択ダイアログを開く
  await input.onChange.first; // 選ばれるまで待つ

  final files = input.files;
  if (files == null || files.isEmpty) return null;

  final file = files.first;
  final reader = html.FileReader();
  reader.readAsText(file);
  await reader.onLoadEnd.first;

  final content = reader.result as String? ?? '';
  return PickedTextFile(file.name, content);
}

// テキストをファイルとしてダウンロード保存する
void downloadText(String filename, String content) {
  final blob = html.Blob([content], 'text/plain;charset=utf-8');
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)..download = filename;
  html.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
  html.Url.revokeObjectUrl(url);
}
