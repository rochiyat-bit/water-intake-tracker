import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/achievement_provider.dart';
import '../../../../core/constants/colors.dart';

/// Achievements screen showing badges and streaks
class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final achievementsAsync = ref.watch(achievementProvider);
    final currentStreakAsync = ref.watch(currentStreakProvider);
    final longestStreakAsync = ref.watch(longestStreakProvider);
    final achievementCount = ref.watch(achievementCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
      ),
      body: achievementsAsync.when(
        data: (achievements) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Streak cards
              Row(
                children: [
                  Expanded(
                    child: currentStreakAsync.when(
                      data: (streak) => _StreakCard(
                        title: 'Current Streak',
                        value: '$streak days',
                        icon: Icons.local_fire_department,
                        color: AppColors.warningOrange,
                      ),
                      loading: () => const _StreakCardLoading(),
                      error: (_, __) => const _StreakCard(
                        title: 'Current Streak',
                        value: '0 days',
                        icon: Icons.local_fire_department,
                        color: AppColors.warningOrange,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: longestStreakAsync.when(
                      data: (streak) => _StreakCard(
                        title: 'Best Streak',
                        value: '$streak days',
                        icon: Icons.star,
                        color: AppColors.goldBadge,
                      ),
                      loading: () => const _StreakCardLoading(),
                      error: (_, __) => const _StreakCard(
                        title: 'Best Streak',
                        value: '0 days',
                        icon: Icons.star,
                        color: AppColors.goldBadge,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Achievement progress
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Progress',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: LinearProgressIndicator(
                              value: achievementCount['total']! > 0
                                  ? achievementCount['unlocked']! /
                                      achievementCount['total']!
                                  : 0,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            '${achievementCount['unlocked']}/${achievementCount['total']}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: AppColors.primaryWaterBlue,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Achievements list
              Text(
                'All Achievements',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),

              ...achievements.map((achievement) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: achievement.isUnlocked
                            ? AppColors.successGreen.withOpacity(0.1)
                            : AppColors.grey200,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Center(
                        child: Text(
                          achievement.iconName,
                          style: TextStyle(
                            fontSize: 24,
                            color: achievement.isUnlocked
                                ? null
                                : AppColors.grey400,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      achievement.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: achievement.isUnlocked
                            ? null
                            : AppColors.grey500,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          achievement.description,
                          style: TextStyle(
                            color: achievement.isUnlocked
                                ? AppColors.grey600
                                : AppColors.grey400,
                          ),
                        ),
                        if (!achievement.isUnlocked) ...[
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: achievement.progressPercentage / 100,
                            minHeight: 4,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${achievement.progress}/${achievement.target}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.grey500,
                            ),
                          ),
                        ],
                      ],
                    ),
                    trailing: achievement.isUnlocked
                        ? const Icon(
                            Icons.check_circle,
                            color: AppColors.successGreen,
                          )
                        : null,
                  ),
                );
              }),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StreakCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.grey600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StreakCardLoading extends StatelessWidget {
  const _StreakCardLoading();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
