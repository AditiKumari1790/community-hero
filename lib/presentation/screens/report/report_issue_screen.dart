import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/enums.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/ai/ai_provider.dart';
import '../../../services/ai/ai_service.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/gradient_button.dart';

class ReportIssueScreen extends ConsumerStatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  ConsumerState<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends ConsumerState<ReportIssueScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  IssueCategory? _selectedCategory;
  AiClassificationResult? _aiResult;
  bool _isAnalyzing = false;
  bool _duplicateDetected = false;
  String _location = 'Auto-detecting location...';

  @override
  void initState() {
    super.initState();
    _detectLocation();
  }

  Future<void> _detectLocation() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() => _location = '123 Main St, San Francisco, CA');
  }

  Future<void> _analyzeWithAi() async {
    setState(() => _isAnalyzing = true);
    final ai = ref.read(aiServiceProvider);
    final result = await ai.classifyImage(Uint8List(0));
    final duplicate = await ai.detectDuplicate(_descController.text, 37.77, -122.42);
    if (mounted) {
      setState(() {
        _aiResult = result;
        _selectedCategory = result.category;
        _duplicateDetected = duplicate;
        _isAnalyzing = false;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report Issue')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MediaPickerRow(onAnalyze: _analyzeWithAi),
            const SizedBox(height: 16),
            if (_isAnalyzing)
              const LinearProgressIndicator()
            else if (_aiResult != null)
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.auto_awesome, color: AppColors.accent),
                        const SizedBox(width: 8),
                        Text('AI Analysis', style: Theme.of(context).textTheme.titleMedium),
                      ],
                    ),
                    const SizedBox(height: 12),
                    CategoryChip(category: _aiResult!.category, selected: true),
                    const SizedBox(height: 8),
                    _ConfidenceBar(label: 'Category', value: _aiResult!.confidence),
                    _ConfidenceBar(label: 'Priority: ${_aiResult!.priority}', value: 0.82),
                    _ConfidenceBar(label: 'Risk Score', value: _aiResult!.riskScore / 100),
                    Text('Department: ${_aiResult!.department}', style: const TextStyle(fontSize: 13)),
                    if (_aiResult!.detectedObjects.isNotEmpty)
                      Text('Detected: ${_aiResult!.detectedObjects.join(', ')}', style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            if (_duplicateDetected)
              Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber, color: AppColors.warning),
                    SizedBox(width: 8),
                    Expanded(child: Text('Possible duplicate report detected nearby')),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title', filled: true),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Description', filled: true),
              maxLines: 4,
            ),
            const SizedBox(height: 12),
            GlassCard(
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Text(_location)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text('Category', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: IssueCategory.values.map((c) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = c),
                  child: CategoryChip(category: c, selected: _selectedCategory == c),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            GradientButton(
              label: 'Submit Report',
              icon: Icons.send,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Report submitted (mock mode)')),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MediaPickerRow extends StatelessWidget {
  const _MediaPickerRow({required this.onAnalyze});

  final VoidCallback onAnalyze;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _MediaButton(icon: Icons.camera_alt, label: 'Camera', onTap: onAnalyze),
        const SizedBox(width: 8),
        _MediaButton(icon: Icons.photo_library, label: 'Gallery', onTap: onAnalyze),
        const SizedBox(width: 8),
        _MediaButton(icon: Icons.videocam, label: 'Video', onTap: () {}),
        const SizedBox(width: 8),
        _MediaButton(icon: Icons.mic, label: 'Voice', onTap: () {}),
      ],
    );
  }
}

class _MediaButton extends StatelessWidget {
  const _MediaButton({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GlassCard(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class _ConfidenceBar extends StatelessWidget {
  const _ConfidenceBar({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label ${(value * 100).toInt()}%', style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: value, minHeight: 6, color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}