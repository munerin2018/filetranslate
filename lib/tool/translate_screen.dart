// =============================================================
// translate_screen.dart
// ファイル翻訳ツールの画面です。
//   1. 「ファイルを選択」で .txt を読み込む（または直接貼り付け）
//   2. 翻訳の向きを選ぶ
//   3. 「翻訳」で行ごとに翻訳（進捗バー表示）
//   4. 「保存」で結果を .txt にダウンロード
// 翻訳は translator.dart、ファイル操作は file_io.dart に分けています。
// =============================================================

import 'dart:async';

import 'package:flutter/material.dart';

import 'file_io.dart';
import 'translator.dart';

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen> {
  final Translator _translator = Translator();
  final TextEditingController _input = TextEditingController();

  Direction _dir = Direction.auto;
  String _fileName = '';
  String _result = '';
  bool _translating = false;
  double _progress = 0;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // ファイルを選んで読み込む
  Future<void> _pickFile() async {
    final file = await pickTextFile();
    if (file == null) {
      _showMessage('ファイルが選ばれませんでした');
      return;
    }
    setState(() {
      _input.text = file.content;
      _fileName = file.name;
      _result = '';
    });
  }

  // 翻訳（行ごとに処理して進捗を表示）
  Future<void> _translate() async {
    final text = _input.text;
    if (text.trim().isEmpty) {
      _showMessage('翻訳する文章がありません');
      return;
    }

    setState(() {
      _translating = true;
      _progress = 0;
      _result = '';
    });

    final lines = text.split('\n');
    final out = <String>[];
    for (int i = 0; i < lines.length; i++) {
      out.add(_translator.translate(lines[i], _dir));
      // 20行ごとに進捗を更新（画面を固まらせない）
      if (i % 20 == 0) {
        setState(() => _progress = (i + 1) / lines.length);
        await Future.delayed(Duration.zero);
      }
    }

    setState(() {
      _result = out.join('\n');
      _progress = 1;
      _translating = false;
    });
  }

  // 結果をファイル保存
  void _save() {
    if (_result.isEmpty) {
      _showMessage('先に翻訳してください');
      return;
    }
    final name = _fileName.isEmpty ? 'translated.txt' : 'translated_$_fileName';
    downloadText(name, _result);
    _showMessage('保存（ダウンロード）しました');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ファイル翻訳ツール'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildControls(),
            if (_translating)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: LinearProgressIndicator(value: _progress),
              ),
            const SizedBox(height: 8),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _buildInputArea()),
                  const SizedBox(width: 8),
                  Expanded(child: _buildResultArea()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 上部の操作（ファイル選択・向き・翻訳・保存）
  Widget _buildControls() {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        OutlinedButton.icon(
          onPressed: _translating ? null : _pickFile,
          icon: const Icon(Icons.upload_file),
          label: const Text('ファイルを選択'),
        ),
        if (_fileName.isNotEmpty)
          Text('📄 $_fileName',
              style: const TextStyle(color: Colors.black54, fontSize: 12)),
        DropdownButton<Direction>(
          value: _dir,
          onChanged: _translating
              ? null
              : (d) {
                  if (d != null) setState(() => _dir = d);
                },
          items: [
            for (final d in Direction.values)
              DropdownMenuItem(value: d, child: Text(directionLabel(d))),
          ],
        ),
        ElevatedButton.icon(
          onPressed: _translating ? null : _translate,
          icon: const Icon(Icons.translate),
          label: const Text('翻訳'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
        ),
        OutlinedButton.icon(
          onPressed: _translating ? null : _save,
          icon: const Icon(Icons.download),
          label: const Text('保存'),
        ),
      ],
    );
  }

  // 原文（編集・貼り付け可）
  Widget _buildInputArea() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('原文', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Expanded(
          child: TextField(
            controller: _input,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'ファイルを選ぶか、ここに直接貼り付け',
            ),
          ),
        ),
      ],
    );
  }

  // 翻訳結果（読み取り専用）
  Widget _buildResultArea() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('翻訳結果', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
              color: Colors.teal.shade50,
            ),
            child: SingleChildScrollView(
              child: SelectableText(
                _result.isEmpty ? '（ここに翻訳結果が出ます）' : _result,
                style: TextStyle(
                  color: _result.isEmpty ? Colors.black38 : Colors.black87,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
