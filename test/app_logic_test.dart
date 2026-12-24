import 'package:flutter_test/flutter_test.dart';
import 'package:anbiya_dua/data/app_database.dart';
import 'package:anbiya_dua/models/prophet_dua.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('اختبارات قاعدة بيانات أدعية الأنبياء', () {
    test('التحقق من وجود الأنبياء والرسل', () {
      expect(AppDatabase.prophets.isNotEmpty, true);
      expect(AppDatabase.prophets.any((p) => p.id == 'adam'), true);
      expect(AppDatabase.prophets.any((p) => p.id == 'muhammad'), true);
    });

    test('التحقق من وجود الأدعية الشريفة', () {
      expect(AppDatabase.allDuas.isNotEmpty, true);
      final adamDuas = AppDatabase.allDuas.where((d) => d.prophetId == 'adam').toList();
      expect(adamDuas.isNotEmpty, true);
      expect(adamDuas.first.text.contains('ظَلَمْنَا أَنفُسَنَا'), true);
    });

    test('تحويل الدعاء إلى JSON ومنه', () {
      final dua = AppDatabase.allDuas.first;
      final json = dua.toJson();
      final parsed = ProphetDua.fromJson(json);

      expect(parsed.id, dua.id);
      expect(parsed.text, dua.text);
      expect(parsed.prophetName, dua.prophetName);
    });
  });
}
