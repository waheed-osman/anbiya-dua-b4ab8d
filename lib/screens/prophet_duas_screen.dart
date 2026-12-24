import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../models/prophet_dua.dart';
import '../providers/app_provider.dart';
import '../widgets/star_crescent_emblem.dart';
import 'dua_detail_screen.dart';

class ProphetDuasScreen extends StatefulWidget {
  final ProphetInfo prophet;
  const ProphetDuasScreen({super.key, required this.prophet});

  @override
  State<ProphetDuasScreen> createState() => _ProphetDuasScreenState();
}

class _ProphetDuasScreenState extends State<ProphetDuasScreen> {
  String _selectedCategory = 'الكل';

  final List<String> _categories = [
    'الكل',
    'من القرآن',
    'جوامع الدعاء',
    'الاستغفار والتوبة',
    'تفريج الكرب',
    'الثبات وحسن الخاتمة',
    'أذكار اليوم والليلة',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final allProphetDuas = provider.getDuasForProphet(widget.prophet.id);

    final filteredDuas = _selectedCategory == 'الكل'
        ? allProphetDuas
        : allProphetDuas.where((d) => d.category == _selectedCategory).toList();

    final isMuhammad = widget.prophet.id == 'muhammad';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const StarCrescentEmblem(size: 26),
            const SizedBox(width: 8),
            Text(widget.prophet.name),
          ],
        ),
      ),
      body: Column(
        children: [
          if (isMuhammad)
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = cat == _selectedCategory;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppTheme.primaryColor,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Theme.of(context).colorScheme.onSurface,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedCategory = cat;
                        });
                      }
                    },
                  );
                },
              ),
            ),
          Expanded(
            child: filteredDuas.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        'لا توجد أدعية مطابقة لهذا التصنيف حالياً',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey[600], fontSize: 16),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppTheme.pagePadding),
                    itemCount: filteredDuas.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final dua = filteredDuas[index];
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
                                  // تأكيد عرض النص كاملاً بدون قطع بـ (...) خصوصاً الآيات والأحاديث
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
          ),
        ],
      ),
    );
  }
}
