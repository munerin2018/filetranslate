// =============================================================
// file_io_stub.dart
// Web以外（自動テストのVMなど）用のダミー。
// ファイル操作はできませんが、呼んでも安全です。
// =============================================================

// 読み込んだファイル（名前と中身）
class PickedTextFile {
  final String name;
  final String content;
  const PickedTextFile(this.name, this.content);
}

// テキストファイルを選んで読み込む（ダミー：何も返さない）
Future<PickedTextFile?> pickTextFile() async => null;

// テキストをファイルとして保存（ダミー：何もしない）
void downloadText(String filename, String content) {}
