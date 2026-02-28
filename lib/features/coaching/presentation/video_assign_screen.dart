import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/config/supabase_config.dart';
import '../provider/coaching_provider.dart';

/// Coach screen for assigning a Gumlet video to a selected athlete.
class VideoAssignScreen extends ConsumerStatefulWidget {
  const VideoAssignScreen({super.key});

  @override
  ConsumerState<VideoAssignScreen> createState() => _VideoAssignScreenState();
}

class _VideoAssignScreenState extends ConsumerState<VideoAssignScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _assetIdController = TextEditingController();
  String? _selectedAthleteId;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _assetIdController.dispose();
    super.dispose();
  }

  String get _coachId => SupabaseConfig.client.auth.currentUser?.id ?? '';

  Future<void> _assignVideo() async {
    if (_selectedAthleteId == null ||
        _titleController.text.trim().isEmpty ||
        _assetIdController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.fillAllFields), behavior: SnackBarBehavior.floating),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref.read(videoRepositoryProvider).assignVideoToAthlete(
        coachId: _coachId,
        athleteId: _selectedAthleteId!,
        gumletAssetId: _assetIdController.text.trim(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.videoAssigned), behavior: SnackBarBehavior.floating),
        );
        _titleController.clear();
        _descriptionController.clear();
        _assetIdController.clear();
        setState(() => _selectedAthleteId = null);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), behavior: SnackBarBehavior.floating),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final athletesAsync = ref.watch(myAthletesProvider(_coachId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          AppStrings.assignVideo,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Athlete Selector
            Text(AppStrings.selectAthlete, style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 8),
            athletesAsync.when(
              data: (athletes) {
                final activeAthletes = athletes.where((a) => a.isActive).toList();
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedAthleteId,
                    hint: Text(AppStrings.chooseAthlete, style: TextStyle(color: AppColors.textSecondary)),
                    dropdownColor: AppColors.surface,
                    underline: const SizedBox(),
                    style: const TextStyle(color: Colors.white),
                    items: activeAthletes.map((a) {
                      return DropdownMenuItem(
                        value: a.athleteId,
                        child: Text(a.athleteName ?? a.athleteEmail ?? 'İdmançı'),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => _selectedAthleteId = value),
                  ),
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('Xəta: $e', style: const TextStyle(color: Colors.red)),
            ),

            const SizedBox(height: 24),

            // Gumlet Asset ID
            Text(AppStrings.gumletAssetId, style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _assetIdController,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                hintText: 'xxxxxxxxxxxxxxxx',
                prefixIcon: Icon(Icons.video_library, color: AppColors.textSecondary),
              ),
            ),

            const SizedBox(height: 24),

            // Video Title
            Text(AppStrings.videoTitle, style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _titleController,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                hintText: AppStrings.videoTitleHint,
                prefixIcon: Icon(Icons.title, color: AppColors.textSecondary),
              ),
            ),

            const SizedBox(height: 24),

            // Description
            Text(AppStrings.videoDescription, style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _descriptionController,
              style: const TextStyle(color: AppColors.textPrimary),
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: AppStrings.videoDescriptionHint,
                prefixIcon: Icon(Icons.description, color: AppColors.textSecondary),
              ),
            ),

            const SizedBox(height: 40),

            // Assign Button
            ElevatedButton(
              onPressed: _isLoading ? null : _assignVideo,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text(AppStrings.assignVideoButton),
            ),
          ],
        ),
      ),
    );
  }
}
