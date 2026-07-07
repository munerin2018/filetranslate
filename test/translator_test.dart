// 翻訳ロジック（Translator）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:filetranslate/tool/translator.dart';

void main() {
  final t = Translator();

  test('自動判定：日本語→英語', () {
    expect(t.translate('こんにちは', Direction.auto), 'hello');
  });
  test('自動判定：英語→日本語', () {
    expect(t.translate('hello', Direction.auto), 'こんにちは');
  });
  test('フレーズ優先（thank you）', () {
    expect(t.translate('thank you', Direction.enToJa), 'ありがとう');
  });
  test('辞書にない語はそのまま', () {
    expect(t.translate('xyz', Direction.enToJa), 'xyz');
  });
  test('空文字は空', () {
    expect(t.translate('   ', Direction.auto), '');
  });
}
