import 'package:flutter/material.dart';

import 'result_screen.dart';

class DictationScreen extends StatelessWidget {
  const DictationScreen({super.key});

  static const routeName = '/dictation';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('받아쓰기 1 / 10'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('현재 진행 상황', style: theme.textTheme.bodyMedium),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: 0.1,
                        minHeight: 10,
                        backgroundColor: const Color(0xFFE6EFF7),
                        color: const Color(0xFF39C9F1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('10%', style: theme.textTheme.bodyMedium),
                ],
              ),
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: const Color(0xFF39C9F1),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF39C9F1).withOpacity(0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.volume_up_rounded, size: 48, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    Text('PLAY', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.replay_rounded),
                      label: const Text('Repeat word'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF39C9F1),
                        side: const BorderSide(color: Color(0xFF39C9F1)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Text('정답을 입력해 주세요', style: theme.textTheme.titleMedium),
                  const Spacer(),
                  const Icon(Icons.edit_rounded, color: Color(0xFF39C9F1)),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 150,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  border: Border.all(color: const Color(0xFFE6EFF7)),
                ),
                child: TextField(
                  maxLines: null,
                  decoration: InputDecoration(
                    hintText: '들리는 단어를 입력하세요...',
                    border: InputBorder.none,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFFA0B1C5),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, ResultScreen.routeName);
                  },
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text('SUBMIT ANSWER'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF39C9F1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
