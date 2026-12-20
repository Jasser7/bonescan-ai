import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../app_state.dart';
import '../app_theme.dart';
import '../services/inference.dart';
import '../strings.dart';
import '../widgets/ui.dart';
import 'result_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  Uint8List? _bytes;
  String _mime = 'image/jpeg';
  bool _busy = false;
  String? _error;

  Future<void> _pick() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, imageQuality: 95);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    setState(() {
      _bytes = bytes;
      _mime = file.mimeType ?? _guessMime(file.name);
      _error = null;
    });
  }

  String _guessMime(String name) {
    final lower = name.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  Future<void> _analyze() async {
    if (_bytes == null || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final started = DateTime.now();
      final prediction = await InferenceService.predict(_bytes!, _mime);
      final elapsed = DateTime.now().difference(started).inMilliseconds;
      if (!mounted) return;
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => ResultScreen(
          prediction: prediction,
          imageBytes: _bytes!,
          elapsedMs: elapsed,
        ),
      ));
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    return GradientScaffold(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 18, 0),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
                Text(s.startScan,
                    style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
              children: [
                GlassCard(
                  padding: const EdgeInsets.all(14),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: _bytes == null
                        ? _EmptyPicker(onTap: _pick, label: s.pickImage)
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.memory(_bytes!, fit: BoxFit.cover),
                          ),
                  ),
                ),
                const SizedBox(height: 14),
                if (_bytes != null)
                  GhostButton(
                    label: s.changeImage,
                    icon: Icons.refresh_rounded,
                    onPressed: _busy ? null : _pick,
                  ),
                const SizedBox(height: 14),
                if (_error != null) ...[
                  GlassCard(
                    color: const Color(0xFF2A1A1A),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline_rounded,
                            color: AppTheme.danger),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(_error!,
                              style: const TextStyle(decoration: TextDecoration.none, 
                                  fontSize: 12, color: AppTheme.text)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                PrimaryButton(
                  label: _busy ? s.analyzing : s.analyze,
                  icon: Icons.auto_awesome_rounded,
                  loading: _busy,
                  onPressed: _bytes == null || _busy ? null : _analyze,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.offline_bolt_outlined,
                        size: 14, color: AppTheme.muted),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(s.offlineNote,
                          style:
                              const TextStyle(decoration: TextDecoration.none, fontSize: 12, color: AppTheme.muted)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyPicker extends StatelessWidget {
  final VoidCallback onTap;
  final String label;
  const _EmptyPicker({required this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceAlt,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.line),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_photo_alternate_outlined,
                size: 44, color: AppTheme.primary),
            const SizedBox(height: 12),
            Text(label,
                style: const TextStyle(decoration: TextDecoration.none, fontWeight: FontWeight.w600, fontSize: 15)),
            const SizedBox(height: 4),
            const Text('JPG · PNG',
                style: TextStyle(decoration: TextDecoration.none, fontSize: 12, color: AppTheme.muted)),
          ],
        ),
      ),
    );
  }
}
