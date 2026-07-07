// =============================================================
// translator.dart
// 翻訳の「処理」だけを集めたファイル（純粋ロジック）。
// 外部APIは使わず、内蔵の辞書で日本語⇔英語の基本語・あいさつを置き換える
// 「簡易翻訳」を行います。辞書にない語はそのまま残ります。
// =============================================================

// 翻訳の向き
enum Direction { auto, jaToEn, enToJa }

String directionLabel(Direction d) {
  switch (d) {
    case Direction.auto:
      return '自動判定';
    case Direction.jaToEn:
      return '日本語 → English';
    case Direction.enToJa:
      return 'English → 日本語';
  }
}

class Translator {
  static const Map<String, String> _jaToEn = {
    'はじめまして': 'nice to meet you',
    'おはようございます': 'good morning',
    'ありがとうございました': 'thank you',
    'ありがとうございます': 'thank you',
    'お元気ですか': 'how are you',
    'こんにちは': 'hello',
    'こんばんは': 'good evening',
    'おはよう': 'good morning',
    'ありがとう': 'thank you',
    'さようなら': 'goodbye',
    'おやすみ': 'good night',
    'すみません': 'excuse me',
    'ごめんなさい': 'sorry',
    'おいしい': 'delicious',
    'わたし': 'I',
    '私': 'I',
    'あなた': 'you',
    '彼女': 'she',
    '彼': 'he',
    '友達': 'friend',
    '家族': 'family',
    '先生': 'teacher',
    '学生': 'student',
    '日本語': 'Japanese',
    '英語': 'English',
    '日本': 'Japan',
    '学校': 'school',
    '名前': 'name',
    '電車': 'train',
    '時間': 'time',
    '食べ物': 'food',
    '水': 'water',
    '本': 'book',
    '猫': 'cat',
    '犬': 'dog',
    '山': 'mountain',
    '海': 'sea',
    '空': 'sky',
    '今日': 'today',
    '明日': 'tomorrow',
    '昨日': 'yesterday',
    '食べる': 'eat',
    '飲む': 'drink',
    '行く': 'go',
    '来る': 'come',
    '見る': 'see',
    '読む': 'read',
    '書く': 'write',
    '好き': 'like',
    '大きい': 'big',
    '小さい': 'small',
    '新しい': 'new',
    '古い': 'old',
    '美しい': 'beautiful',
    '元気': 'fine',
    'とても': 'very',
    'これ': 'this',
    'それ': 'that',
    '何': 'what',
    'はい': 'yes',
    'いいえ': 'no',
    '赤': 'red',
    '青': 'blue',
    '白': 'white',
    '黒': 'black',
  };

  static const Map<String, String> _enPhraseToJa = {
    'nice to meet you': 'はじめまして',
    'good morning': 'おはよう',
    'good evening': 'こんばんは',
    'good night': 'おやすみ',
    'thank you': 'ありがとう',
    'how are you': 'お元気ですか',
    'excuse me': 'すみません',
  };

  static const Map<String, String> _enWordToJa = {
    'hello': 'こんにちは',
    'hi': 'やあ',
    'goodbye': 'さようなら',
    'bye': 'さようなら',
    'thanks': 'ありがとう',
    'sorry': 'ごめんなさい',
    'yes': 'はい',
    'no': 'いいえ',
    'i': '私',
    'you': 'あなた',
    'he': '彼',
    'she': '彼女',
    'friend': '友達',
    'family': '家族',
    'teacher': '先生',
    'student': '学生',
    'water': '水',
    'book': '本',
    'cat': '猫',
    'dog': '犬',
    'mountain': '山',
    'sea': '海',
    'sky': '空',
    'school': '学校',
    'name': '名前',
    'train': '電車',
    'time': '時間',
    'food': '食べ物',
    'today': '今日',
    'tomorrow': '明日',
    'yesterday': '昨日',
    'eat': '食べる',
    'drink': '飲む',
    'go': '行く',
    'come': '来る',
    'see': '見る',
    'read': '読む',
    'write': '書く',
    'like': '好き',
    'big': '大きい',
    'small': '小さい',
    'new': '新しい',
    'old': '古い',
    'beautiful': '美しい',
    'fine': '元気',
    'very': 'とても',
    'this': 'これ',
    'that': 'それ',
    'what': '何',
    'red': '赤',
    'blue': '青',
    'white': '白',
    'black': '黒',
    'japan': '日本',
    'english': '英語',
    'japanese': '日本語',
  };

  static final RegExp _japanese = RegExp('[぀-ヿ一-龯]');

  // 翻訳の入口
  String translate(String input, Direction direction) {
    final text = input.trim();
    if (text.isEmpty) return '';

    Direction dir = direction;
    if (dir == Direction.auto) {
      dir = _japanese.hasMatch(text) ? Direction.jaToEn : Direction.enToJa;
    }
    return dir == Direction.jaToEn ? _jaToEnText(text) : _enToJaText(text);
  }

  // 日本語 → 英語（辞書語を長い順に置換）
  String _jaToEnText(String input) {
    final keys = _jaToEn.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    String result = input;
    for (final key in keys) {
      result = result.replaceAll(key, ' ${_jaToEn[key]} ');
    }
    return result.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  // 英語 → 日本語（フレーズ→単語の順）
  String _enToJaText(String input) {
    String result = input;
    final phrases = _enPhraseToJa.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    for (final phrase in phrases) {
      final re = RegExp(r'\b' + phrase + r'\b', caseSensitive: false);
      result = result.replaceAll(re, _enPhraseToJa[phrase]!);
    }
    result = result.replaceAllMapped(RegExp(r"[a-zA-Z']+"), (m) {
      final word = m[0]!.toLowerCase();
      return _enWordToJa[word] ?? m[0]!;
    });
    return result.trim();
  }
}
