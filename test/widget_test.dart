// 原文を入力→翻訳で結果が出ることを確認する簡単なテストです。

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:filetranslate/main.dart';

void main() {
  testWidgets('原文を入れて翻訳すると結果が出る', (WidgetTester tester) async {
    await tester.pumpWidget(const FileTranslateApp());
    await tester.pump();

    // 原文の入力欄に hello を入れる
    await tester.enterText(find.byType(TextField), 'hello');
    // 「翻訳」ボタンを押す
    await tester.tap(find.text('翻訳'));
    await tester.pumpAndSettle();

    // 翻訳結果に こんにちは が出る
    expect(find.text('こんにちは'), findsOneWidget);
  });
}
