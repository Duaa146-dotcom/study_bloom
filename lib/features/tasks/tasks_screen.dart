import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/encouragement_messages.dart';
import '../../core/constants/plant_stages.dart';
import '../../data/local_storage/garden_state_provider.dart';
import '../../shared_widgets/animated_plant_widget.dart';

/// Screen 2 — مهامي (Tasks Screen)
///
/// Features the growing plant character with warm Arabic encouragement at the
/// top and a simple, subject-free task checklist below.
class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GardenStateProvider>();
    final activePlant = provider.activePlant;
    final stage = activePlant?.growthStage ?? PlantGrowthStage.seed;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.softIvory,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.softBorder),
              ),
              child: Row(
                children: [
                  AnimatedPlantWidget(
                    plantType: activePlant?.plantType ?? PlantType.oliveTree,
                    growthStage: stage,
                    size: 68,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      EncouragementMessages.forStage(stage),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: provider.tasks.isEmpty
                  ? Center(
                      child: Text(
                        'لا توجد مهام بعد.. أضف مهمة بسيطة لتنمو نبتتك 🌱',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.separated(
                      itemCount: provider.tasks.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final task = provider.tasks[index];
                        return Card(
                          child: CheckboxListTile(
                            value: task.isCompleted,
                            title: Text(task.title),
                            onChanged: (_) =>
                                provider.toggleTaskCompletion(task.id),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
