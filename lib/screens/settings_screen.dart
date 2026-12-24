import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/star_crescent_emblem.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            StarCrescentEmblem(size: 26),
            SizedBox(width: 8),
            Text('الإعدادات'),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        children: [
          Card(
            child: SwitchListTile(
              secondary: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_active_rounded,
                    color: AppTheme.primaryColor),
              ),
              title: const Text('التنبيهات اليومية',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('تذكير يومي بدعاء مستجاب الساعة 8 صباحاً'),
              value: provider.notificationsEnabled,
              onChanged: (val) {
                provider.setNotificationsEnabled(val);
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.accentColor.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.text_fields_rounded,
                            color: AppTheme.accentColor),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'حجم خط الأدعية',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('صغير', style: TextStyle(fontSize: 14)),
                      Expanded(
                        child: Slider(
                          value: provider.fontSize,
                          min: 16.0,
                          max: 32.0,
                          divisions: 8,
                          label: provider.fontSize.round().toString(),
                          onChanged: (val) {
                            provider.setFontSize(val);
                          },
                        ),
                      ),
                      const Text('كبير', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      'رَبَّنَا ظَلَمْنَا أَنفُسَنَا',
                      style: TextStyle(
                        fontSize: provider.fontSize,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.info_outline_rounded,
                    color: Colors.blue),
              ),
              title: const Text('عن التطبيق',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text(
                  'تطبيق إسلامي شامل لعرض أدعية الأنبياء والمرسلين المذكورة في القرآن الكريم.'),
              trailing: const Text('v1.0.0',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
