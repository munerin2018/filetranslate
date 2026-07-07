// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、翻訳ツール画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'tool/translate_screen.dart';

void main() {
  runApp(const FileTranslateApp());
}

class FileTranslateApp extends StatelessWidget {
  const FileTranslateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ファイル翻訳ツール',
      debugShowCheckedModeBanner: false, // 右上のDEBUG帯を消す
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const TranslateScreen(),
    );
  }
}
