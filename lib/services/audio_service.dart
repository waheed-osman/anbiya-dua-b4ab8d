import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class QuranEdition {
  final String identifier;
  final String englishName;
  final String name;

  QuranEdition({required this.identifier, required this.englishName, required this.name});

  factory QuranEdition.fromJson(Map<String, dynamic> json) {
    return QuranEdition(
      identifier: json['identifier'] ?? '',
      englishName: json['englishName'] ?? '',
      name: json['name'] ?? '',
    );
  }
}

class ArchiveItem {
  final String title;
  final String downloadUrl;

  ArchiveItem({required this.title, required this.downloadUrl});
}

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _player = AudioPlayer();

  Future<String?> getAyahAudioUrl(int surah, int ayah, {String? customEdition}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final edition = customEdition ?? prefs.getString('selected_quran_edition') ?? 'ar.alafasy';
      final url = Uri.parse('https://api.alquran.cloud/v1/ayah/$surah:$ayah/$edition');
      final res = await http.get(url);
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        final audioUrl = data['data']?['audio'];
        if (audioUrl != null && audioUrl.toString().isNotEmpty) {
          return audioUrl.toString();
        }
      }
    } catch (_) {}
    return null;
  }

  Future<List<QuranEdition>> fetchAvailableEditions() async {
    try {
      final url = Uri.parse('https://api.alquran.cloud/v1/edition/format/audio');
      final res = await http.get(url);
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        final list = data['data'] as List? ?? [];
        return list
            .map((e) => QuranEdition.fromJson(e))
            .where((e) => e.identifier.startsWith('ar.') || e.identifier.contains('alafasy') || e.identifier.contains('minshawi') || e.identifier.contains('sudais'))
            .toList();
      }
    } catch (_) {}
    return [
      QuranEdition(identifier: 'ar.alafasy', englishName: 'Mishary Rashid Alafasy', name: 'مشاري العفاسي'),
      QuranEdition(identifier: 'ar.abdulbasit', englishName: 'Abdul Basit', name: 'عبد الباسط عبد الصمد'),
      QuranEdition(identifier: 'ar.minshawi', englishName: 'Mohamed Siddiq El-Minshawi', name: 'محمد صديق المنشاوي'),
      QuranEdition(identifier: 'ar.sudais', englishName: 'Abdurrahman As-Sudais', name: 'عبد الرحمن السديس'),
    ];
  }

  Future<List<ArchiveItem>> fetchSalahAlJamalDuas() async {
    try {
      final url = Uri.parse('https://archive.org/metadata/20230913_20230913_2344');
      final res = await http.get(url);
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        final files = data['files'] as List? ?? [];
        final server = data['server'] ?? '';
        final dir = data['dir'] ?? '';

        List<ArchiveItem> items = [];
        for (var f in files) {
          final name = f['name']?.toString() ?? '';
          if (name.toLowerCase().endsWith('.mp3')) {
            final encodedName = Uri.encodeComponent(name);
            final downloadUrl = 'https://$server$dir/$encodedName';
            final title = f['title']?.toString() ?? name.replaceAll('.mp3', '').replaceAll('_', ' ');
            items.add(ArchiveItem(title: title, downloadUrl: downloadUrl));
          }
        }
        return items;
      }
    } catch (_) {}
    return [];
  }

  AudioPlayer get player => _player;

  Future<void> stop() async {
    await _player.stop();
  }
}

