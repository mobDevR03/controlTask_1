import 'package:flutter/material.dart';

class FeedbackHeader extends StatelessWidget {
  const FeedbackHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // небольшой “бейдж”
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: cs.primary.withOpacity(0.12),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.mail_outline, size: 18, color: cs.primary),
              const SizedBox(width: 6),
              Text(
                'Feedback',
                style: TextStyle(color: cs.primary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Напишите нам',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          'Введите ваше имя и нажмите кнопку отправки.',
          style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.75)),
        ),
      ],
    );
  }
}
