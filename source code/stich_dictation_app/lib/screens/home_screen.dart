import 'package:flutter/material.dart';

import 'dictation_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderSection(theme: theme),
              const SizedBox(height: 18),
              _StatsRow(theme: theme),
              const SizedBox(height: 20),
              _LearningCard(theme: theme),
              const SizedBox(height: 24),
              Text('오늘의 활동', style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              _ActivityCard(
                theme: theme,
                title: 'Start Dictation',
                subtitle: '받아쓰기를 시작해요! 오늘 5개의 단어가 있어요.',
                buttonText: 'GO!',
                accentColor: const Color(0xFF39C9F1),
                icon: Icons.edit_rounded,
                onPressed: () {
                  Navigator.pushNamed(context, DictationScreen.routeName);
                },
              ),
              const SizedBox(height: 16),
              _ActivityCard(
                theme: theme,
                title: 'Practice Words',
                subtitle: '어려웠던 단어를 다시 연습해요.',
                buttonText: 'Practice',
                accentColor: const Color(0xFFFFC857),
                icon: Icons.menu_book_rounded,
                onPressed: () {
                  Navigator.pushNamed(context, DictationScreen.routeName);
                },
              ),
              const SizedBox(height: 16),
              _ActivityCard(
                theme: theme,
                title: 'My Score',
                subtitle: '별을 얼마나 모았는지 확인해요.',
                buttonText: 'View',
                accentColor: const Color(0xFF5FE3A1),
                icon: Icons.emoji_events_rounded,
                onPressed: () {
                  Navigator.pushNamed(context, ResultScreen.routeName);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundColor: Color(0xFFFFE0E6),
          child: Icon(Icons.face_rounded, color: Color(0xFFFF6B8A)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('좋은 아침!', style: theme.textTheme.bodyMedium),
              Text('안녕하세요, 민지!', style: theme.textTheme.titleLarge),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(10),
          child: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            theme: theme,
            icon: Icons.local_fire_department_rounded,
            title: '연속 학습',
            value: '5일',
            helper: '+1 오늘',
            color: const Color(0xFFFFC857),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            theme: theme,
            icon: Icons.stars_rounded,
            title: '별 점수',
            value: '120',
            helper: '+15',
            color: const Color(0xFF5FE3A1),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.theme,
    required this.icon,
    required this.title,
    required this.value,
    required this.helper,
    required this.color,
  });

  final ThemeData theme;
  final IconData icon;
  final String title;
  final String value;
  final String helper;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(title, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                value,
                style: theme.textTheme.titleLarge?.copyWith(fontSize: 20),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  helper,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LearningCard extends StatelessWidget {
  const _LearningCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF39C9F1), Color(0xFF7EE8FA)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF39C9F1).withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ready to learn?\n오늘도 재미있게 공부해요!',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '새로운 단어 5개가 준비되어 있어요.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.lightbulb_outline, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.theme,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.accentColor,
    required this.icon,
    required this.onPressed,
  });

  final ThemeData theme;
  final String title;
  final String subtitle;
  final String buttonText;
  final Color accentColor;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: accentColor, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              ),
              child: Text(buttonText),
            ),
          ),
        ],
      ),
    );
  }
}
