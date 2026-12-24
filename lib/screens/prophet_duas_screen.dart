import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../models/prophet_dua.dart';
import '../providers/app_provider.dart';
import '../widgets/star_crescent_emblem.dart';
import 'dua_detail_screen.dart';

class ProphetDuasScreen extends StatelessWidget {
  final ProphetInfo prophet;
  const ProphetDuasScreen({super.key, required this.prophet});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final duas = provider.getDuasForProphet(prophet.id);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const StarCrescentEmblem(size: 26),
            const SizedBox(width: 8),
            Text(prophet.name),
          ],
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        itemCount: duas.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final dua = duas[index];
          return Card(
            child: InkWell(
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DuaDetailScreen(dua: dua),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            dua.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            dua.isFavorite
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: dua.isFavorite
                                ? AppTheme.accentColor
                                : Colors.grey,
                          ),
                          onPressed: () {
                            provider.toggleFavorite(dua.id);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      dua.text,
                      style: TextStyle(
                        fontSize: provider.fontSize * 0.9,
                        fontFamily: 'serif',
                        height: 1.6,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            dua.source,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                        const Text(
                          'التفاصيل ←',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.accentColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
