import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/encouragement_messages.dart';
import '../../core/utils/time_formatter.dart';
import '../../data/local_storage/garden_state_provider.dart';

/// Screen 3 — التوقيت (Timer & Mood Screen)
///
/// Hosts the gentle "الحالة المزاجية" check-in and cozy study timer.
class TimerMoodScreen extends StatelessWidget {
  const TimerMoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GardenStateProvider>();
    final mood = provider.progress.lastMood;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'الحالة المزاجية',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: StudyMood.values.map((item) {
                final selected = item == mood;
                return ChoiceChip(
                  label: Text('${item.emoji} ${item.arabicLabel}'),
                  selected: selected,
                  selectedColor: AppColors.softMintTint,
                  onSelected: (_) => provider.updateMood(item),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      mood.encouragement,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      TimeFormatter.formatMinutesSeconds(
                        mood.suggestedMinutes * 60,
                      ),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            color: AppColors.deepForest,
                            fontSize: 40,
                          ),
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
