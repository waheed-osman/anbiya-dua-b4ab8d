import 'package:flutter_test/flutter_test.dart';
import 'package:anbiya_dua/models/prophet_dua.dart';
import 'package:anbiya_dua/data/app_database.dart';

void main() {
  test('ProphetDua model json serialization test', () {
    final dua = ProphetDua(
      id: 'test_1',
      prophetId: 'adam',
      prophetName: 'آدم عليه السلام',
      title: 'اختبار الدعاء',
      text: 'رَبَّنَا ظَلَمْنَا أَنفُسَنَا',
      source: 'سورة الأعراف',
      explanation: 'تفسير تجريبي',
      isFavorite: true,
    );

    final json = dua.toJson();
    final decoded = ProphetDua.fromJson(json);

    expect(decoded.id, 'test_1');
    expect(decoded.prophetName, 'آدم عليه السلام');
    expect(decoded.isFavorite, true);
  });

  test('AppDatabase contains valid prophets and duas', () {
    expect(AppDatabase.prophets.isNotEmpty, true);
    expect(AppDatabase.allDuas.isNotEmpty, true);

    for (var prophet in AppDatabase.prophets) {
      final matchedDuas = AppDatabase.allDuas.where((d) => d.prophetId == prophet.id);
      expect(matchedDuas.isNotEmpty, true);
    }
  });
}
