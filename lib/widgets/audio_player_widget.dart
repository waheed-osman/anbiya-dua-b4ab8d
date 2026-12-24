import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_theme.dart';
import '../services/audio_service.dart';

class AudioPlayerWidget extends StatefulWidget {
  final int? surah;
  final int? ayah;
  final String duaText;

  const AudioPlayerWidget({
    super.key,
    required this.surah,
    required this.ayah,
    required this.duaText,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  bool _isLoading = false;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  String? _currentAudioUrl;
  final AudioPlayer _player = AudioService().player;

  @override
  void initState() {
    super.initState();
    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
        });
      }
    });
    _player.onDurationChanged.listen((d) {
      if (mounted) {
        setState(() {
          _duration = d;
        });
      }
    });
    _player.onPositionChanged.listen((p) {
      if (mounted) {
        setState(() {
          _position = p;
        });
      }
    });
  }

  @override
  void dispose() {
    _player.stop();
    super.dispose();
  }

  Future<void> _togglePlay() async {
    try {
      if (_isPlaying) {
        await _player.pause();
        return;
      }

      setState(() {
        _isLoading = true;
      });

      if (_currentAudioUrl == null && widget.surah != null && widget.ayah != null) {
        _currentAudioUrl = await AudioService().getAyahAudioUrl(widget.surah!, widget.ayah!);
      }

      if (_currentAudioUrl == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('الاتصال بالإنترنت مطلوب للاستماع، ويمكنك القراءة دائماً بدون إنترنت')),
          );
        }
        setState(() {
          _isLoading = false;
        });
        return;
      }

      await _player.play(UrlSource(_currentAudioUrl!));
      setState(() {
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('الاتصال بالإنترنت مطلوب للاستماع، ويمكنك القراءة دائماً بدون إنترنت')),
        );
      }
      setState(() {
        _isLoading = false;
        _isPlaying = false;
      });
    }
  }

  Future<void> _showEditionDialog() async {
    final editions = await AudioService().fetchAvailableEditions();
    final prefs = await SharedPreferences.getInstance();
    String current = prefs.getString('selected_quran_edition') ?? 'ar.alafasy';

    if (!mounted) return;

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('اختر القارئ'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: editions.length,
              itemBuilder: (context, index) {
                final e = editions[index];
                final isSelected = e.identifier == current;
                return ListTile(
                  title: Text(e.name.isNotEmpty ? e.name : e.englishName),
                  subtitle: Text(e.identifier),
                  trailing: isSelected ? const Icon(Icons.check, color: AppTheme.accentColor) : null,
                  onTap: () async {
                    await prefs.setString('selected_quran_edition', e.identifier);
                    setState(() {
                      _currentAudioUrl = null;
                    });
                    if (context.mounted) Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.surah == null || widget.ayah == null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        ),
        child: const Row(
          children: [
            Icon(Icons.info_outline_rounded, size: 18, color: Colors.amber),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'قراءة فقط — لا يتوفر بث صوتي حالياً',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: _isLoading ? null : _togglePlay,
                icon: _isLoading
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : Icon(_isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded),
                label: Text(_isPlaying ? 'إيقاف مؤقت' : 'استماع أونلاين للآية'),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: 'تغيير القارئ',
              onPressed: _showEditionDialog,
              icon: const Icon(Icons.settings_voice_rounded, color: AppTheme.primaryColor),
            ),
          ],
        ),
        if (_isPlaying || _position > Duration.zero) ...[
          const SizedBox(height: 8),
          Slider(
            min: 0,
            max: _duration.inMilliseconds.toDouble() > 0 ? _duration.inMilliseconds.toDouble() : 1.0,
            value: _position.inMilliseconds.toDouble().clamp(0.0, _duration.inMilliseconds.toDouble() > 0 ? _duration.inMilliseconds.toDouble() : 1.0),
            onChanged: (val) async {
              await _player.seek(Duration(milliseconds: val.toInt()));
            },
          ),
        ],
      ],
    );
  }
}

