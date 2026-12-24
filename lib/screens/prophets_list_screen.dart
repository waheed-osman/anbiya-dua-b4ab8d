import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../data/app_database.dart';
import '../widgets/star_crescent_emblem.dart';
import 'prophet_duas_screen.dart';

class ProphetsListScreen extends StatelessWidget {
  const ProphetsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            StarCrescentEmblem(size: 26),
            SizedBox(width: 8),
            Text('أنبياء الله ورسله'),
          ],
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        itemCount: AppDatabase.prophets.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final prophet = AppDatabase.prophets[index];
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              title: Text(
                prophet.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(prophet.title, style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.bookmark_border_rounded, size: 14, color: AppTheme.accentColor),
                      const SizedBox(width: 4),
                      Text(
                        '${prophet.duaCount} أدعية مباركة',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.accentColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProphetDuasScreen(prophet: prophet),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
