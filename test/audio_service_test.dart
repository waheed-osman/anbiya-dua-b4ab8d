import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:anbiya_dua/services/audio_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues(<String, Object>{});
  test('AudioService initialization test', () {
    final service = AudioService();
    expect(service, isNotNull);
  });
}

