import 'package:flutter/material.dart';

import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  static const routeName = '/result';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = const [
      WordResult(word: '사과', meaning: 'Apple', correct: true),
      WordResult(word: '기자', meaning: 'Train', correct: false, correction: '기차'),
      WordResult(word: '우유', meaning: 'Milk', correct: true),
      WordResult(word: '호랑', meaning: 'Tiger', correct: false, correction: '호랑이'),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Text('결과 확인하기', style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.star_rounded, color: Color(0xFFFFC857), size: 36),
                  SizedBox(width: 4),
                  Icon(Icons.star_rounded, color: Color(0xFFFFC857), size: 44),
                  SizedBox(width: 4),
                  Icon(Icons.star_rounded, color: Color(0xFFFFC857), size: 36),
                ],
              ),
              const SizedBox(height: 12),
              Text('참 잘했어요!', style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Text('정말 대단한 실력이에요!', style: theme.textTheme.bodyMedium),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text('나의 점수', style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 8),
                    Text(
                      '8 / 10',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 32,
                        color: const Color(0xFF39C9F1),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('내가 쓴 단어들', style: theme.textTheme.titleMedium),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _ResultRow(item: items[index]),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('다시 하기'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF39C9F1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/',
                      (route) => false,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF3B4A5A),
                    side: const BorderSide(color: Color(0xFFE6EFF7)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: const Text('처음으로 가기'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WordResult {
  const WordResult({
    required this.word,
    required this.meaning,
    required this.correct,
    this.correction,
  });

  final String word;
  final String meaning;
  final bool correct;
  final String? correction;
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.item});

  final WordResult item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = item.correct ? const Color(0xFF5FE3A1) : const Color(0xFFFF8B8B);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: item.correct ? null : Border.all(color: accent.withOpacity(0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: accent.withOpacity(0.2),
            child: Icon(
              item.correct ? Icons.check_rounded : Icons.close_rounded,
              color: accent,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.word,
                  style: theme.textTheme.titleMedium?.copyWith(fontSize: 16),
                ),
                Text(item.meaning, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          if (!item.correct && item.correction != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: RichText(
                text: TextSpan(
                  style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  children: [
                    TextSpan(text: item.word, style: const TextStyle(color: Color(0xFFFF8B8B))),
                    const TextSpan(text: '  →  ', style: TextStyle(color: Color(0xFF9AA7B4))),
                    TextSpan(text: item.correction, style: TextStyle(color: accent)),
                  ],
                ),
              ),
            ),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFE6F6FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.volume_up_rounded, color: Color(0xFF39C9F1), size: 18),
          ),
        ],
      ),
    );
  }
}
