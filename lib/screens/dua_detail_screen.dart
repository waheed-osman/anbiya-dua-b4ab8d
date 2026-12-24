import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../core/app_theme.dart';
import '../models/prophet_dua.dart';
import '../providers/app_provider.dart';
import '../widgets/star_crescent_emblem.dart';
import '../widgets/audio_player_widget.dart';

class DuaDetailScreen extends StatelessWidget {
  final ProphetDua dua;
  const DuaDetailScreen({super.key, required this.dua});

  int? _extractSurah(String source) {
    if (source.contains('البقرة')) return 2;
    if (source.contains('آل عمران')) return 3;
    if (source.contains('النساء')) return 4;
    if (source.contains('المائدة')) return 5;
    if (source.contains('الأنعام')) return 6;
    if (source.contains('الأعراف')) return 7;
    if (source.contains('يونس')) return 10;
    if (source.contains('هود')) return 11;
    if (source.contains('يوسف')) return 12;
    if (source.contains('إبراهيم')) return 14;
    if (source.contains('الحجر')) return 15;
    if (source.contains('النحل')) return 16;
    if (source.contains('الإسراء')) return 17;
    if (source.contains('الكهف')) return 18;
    if (source.contains('مريم')) return 19;
    if (source.contains('طه')) return 20;
    if (source.contains('الأنبياء')) return 21;
    if (source.contains('المؤمنون')) return 23;
    if (source.contains('الشعراء')) return 26;
    if (source.contains('النمل')) return 27;
    if (source.contains('القصص')) return 28;
    if (source.contains('العنكبوت')) return 29;
    if (source.contains('الروم')) return 30;
    if (source.contains('لقمان')) return 31;
    if (source.contains('السجدة')) return 32;
    if (source.contains('الأحزاب')) return 33;
    if (source.contains('سبأ')) return 34;
    if (source.contains('فاطر')) return 35;
    if (source.contains('يس')) return 36;
    if (source.contains('الصافات')) return 37;
    if (source.contains('ص')) return 38;
    if (source.contains('الزمر')) return 39;
    if (source.contains('غافر')) return 40;
    if (source.contains('فصلت')) return 41;
    if (source.contains('الشورى')) return 42;
    if (source.contains('الزخرف')) return 43;
    if (source.contains('الدخان')) return 44;
    if (source.contains('الجاثية')) return 45;
    if (source.contains('الأحقاف')) return 46;
    if (source.contains('محمد')) return 47;
    if (source.contains('الفتح')) return 48;
    if (source.contains('الحجرات')) return 49;
    if (source.contains('ق')) return 50;
    if (source.contains('الذاريات')) return 51;
    if (source.contains('الطور')) return 52;
    if (source.contains('النجم')) return 53;
    if (source.contains('القمر')) return 54;
    if (source.contains('الرحمن')) return 55;
    if (source.contains('الواقعة')) return 56;
    if (source.contains('الحديد')) return 57;
    if (source.contains('المجادلة')) return 58;
    if (source.contains('الحشر')) return 59;
    if (source.contains('الممتحنة')) return 60;
    if (source.contains('الصف')) return 61;
    if (source.contains('الجمعة')) return 62;
    if (source.contains('المنافقون')) return 63;
    if (source.contains('التغابن')) return 64;
    if (source.contains('الطلاق')) return 65;
    if (source.contains('التحريم')) return 66;
    if (source.contains('الملك')) return 67;
    if (source.contains('القلم')) no_ayah: return 68;
    if (source.contains('نوح')) return 71;
    if (source.contains('الجن')) return 72;
    if (source.contains('المزمل')) return 73;
    if (source.contains('المدثر')) return 74;
    if (source.contains('القيامة')) return 75;
    if (source.contains('الإنسان')) return 76;
    if (source.contains('المرسلات')) return 77;
    return null;
  }

  int? _extractAyah(String source) {
    final reg = RegExp(r'(\d+)');
    final match = reg.firstMatch(source);
    if (match != null) {
      final val = int.tryParse(match.group(1) ?? '');
      if (val != null && val < 300) return val;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final currentDua = provider.duas.firstWhere((d) => d.id == dua.id, orElse: () => dua);

    final surah = _extractSurah(currentDua.source);
    final ayah = _extractAyah(currentDua.source);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const StarCrescentEmblem(size: 26),
            const SizedBox(width: 8),
            Text(currentDua.prophetName),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              currentDua.isFavorite
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: currentDua.isFavorite ? AppTheme.accentColor : Colors.white,
            ),
            onPressed: () {
              provider.toggleFavorite(currentDua.id);
            },
          ),
          IconButton(
            icon: const Icon(Icons.share_rounded),
            onPressed: () {
              Share.share(
                '${currentDua.title}\n\n${currentDua.text}\n\n(${currentDua.source})\n\nمتوفر في تطبيق أدعية الأنبياء',
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          currentDua.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.accentColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            currentDua.prophetName,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.accentColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.05),
                        borderRadius:
                            BorderRadius.circular(AppTheme.cardRadius),
                        border: Border.all(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.2),
                        ),
                      ),
                      child: SelectableText(
                        currentDua.text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: provider.fontSize,
                          fontFamily: 'serif',
                          height: 1.8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AudioPlayerWidget(
                      surah: currentDua.source.contains('سورة') ? surah : null,
                      ayah: currentDua.source.contains('سورة') ? ayah : null,
                      duaText: currentDua.text,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Icon(Icons.menu_book_rounded,
                            size: 18, color: AppTheme.accentColor),
                        const SizedBox(width: 8),
                        Text(
                          currentDua.source,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 32),
                    const Text(
                      'التفسير والتدبر:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currentDua.explanation,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () {
                              Clipboard.setData(
                                  ClipboardData(text: currentDua.text));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('تم نسخ الدعاء بنجاح'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            icon: const Icon(Icons.copy_rounded),
                            label: const Text('نسخ النص'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Share.share(
                                '${currentDua.title}\n\n${currentDua.text}\n\n(${currentDua.source})',
                              );
                            },
                            icon: const Icon(Icons.share_rounded),
                            label: const Text('مشاركة'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

