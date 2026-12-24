import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../core/app_theme.dart';
import '../services/audio_service.dart';
import '../widgets/star_crescent_emblem.dart';

class SalahAljamalScreen extends StatefulWidget {
  const SalahAljamalScreen({super.key});

  @override
  State<SalahAljamalScreen> createState() => _SalahAljamalScreenState();
}

class _SalahAljamalScreenState extends State<SalahAljamalScreen> {
  List<ArchiveItem> _items = [];
  bool _isLoading = true;
  String? _playingUrl;
  bool _isPlaying = false;
  final AudioPlayer _player = AudioService().player;

  @override
  void initState() {
    super.initState();
    _loadItems();
    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
        });
      }
    });
  }

  Future<void> _loadItems() async {
    final items = await AudioService().fetchSalahAlJamalDuas();
    if (mounted) {
      setState(() {
        _items = items;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _player.stop();
    super.dispose();
  }

  Future<void> _playItem(String url) async {
    try {
      if (_playingUrl == url && _isPlaying) {
        await _player.pause();
        return;
      }
      _playingUrl = url;
      await _player.play(UrlSource(url));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('الاتصال بالإنترنت مطلوب للاستماع، ويمكنك القراءة دائماً بدون إنترنت')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            StarCrescentEmblem(size: 26),
            SizedBox(width: 8),
            Text('تسجيلات الشيخ صلاح الجمل'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.wifi_off_rounded, size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        const Text(
                          'الاتصال بالإنترنت مطلوب للاستماع، ويمكنك القراءة دائماً بدون إنترنت',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () {
                            setState(() {
                              _isLoading = true;
                            });
                            _loadItems();
                          },
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(AppTheme.pagePadding),
                  itemCount: _items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    final isCurrentPlaying = _playingUrl == item.downloadUrl && _isPlaying;
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isCurrentPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        title: Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        subtitle: const Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: Text('أدعية الأنبياء - الشيخ صلاح الجمل', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            isCurrentPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                            color: AppTheme.accentColor,
                            size: 32,
                          ),
                          onPressed: () => _playItem(item.downloadUrl),
                        ),
                        onTap: () => _playItem(item.downloadUrl),
                      ),
                    );
                  },
                ),
    );
  }
}

