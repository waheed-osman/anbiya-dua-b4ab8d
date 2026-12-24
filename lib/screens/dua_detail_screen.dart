import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../core/app_theme.dart';
import '../models/prophet_dua.dart';
import '../providers/app_provider.dart';
import '../widgets/star_crescent_emblem.dart';

class DuaDetailScreen extends StatelessWidget {
  final ProphetDua dua;
  const DuaDetailScreen({super.key, required this.dua});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final currentDua = provider.duas.firstWhere((d) => d.id == dua.id, orElse: () => dua);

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
