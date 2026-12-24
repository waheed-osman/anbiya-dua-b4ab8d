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
      category: 'الاستغفار والتوبة',
      isFavorite: true,
    );

    final json = dua.toJson();
    final decoded = ProphetDua.fromJson(json);

    expect(decoded.id, 'test_1');
    expect(decoded.prophetName, 'آدم عليه السلام');
    expect(decoded.category, 'الاستغفار والتوبة');
    expect(decoded.isFavorite, true);
  });

  test('AppDatabase contains valid prophets and duas', () {
    expect(AppDatabase.prophets.isNotEmpty, true);
    expect(AppDatabase.allDuas.isNotEmpty, true);

    // Verify correct spelling of Yunus and Zakariya title
    final yunus = AppDatabase.prophets.firstWhere((p) => p.id == 'yunus');
    expect(yunus.name, 'يونس عليه السلام');

    final zakariya = AppDatabase.prophets.firstWhere((p) => p.id == 'zakariya');
    expect(zakariya.title, 'النبي الصالح');

    // Verify Muhammad duas include authentic hadiths and categories
    final muhammadDuas = AppDatabase.allDuas.where((d) => d.prophetId == 'muhammad').toList();
    expect(muhammadDuas.length >= 22, true);
    
    final sayedIstighfar = muhammadDuas.firstWhere((d) => d.title == 'سيد الاستغفار');
    expect(sayedIstighfar.source, 'صحيح البخاري');
  });
}
