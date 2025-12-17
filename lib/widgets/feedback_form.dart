import 'package:flutter/material.dart';

class FeedbackForm extends StatefulWidget {
  const FeedbackForm({super.key});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  String _name = '';
  bool _isSent = false;

  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final trimmed = _name.trim();

    if (trimmed.isEmpty) {
      setState(() {
        _errorText = 'Введите имя';
        _isSent = false;
      });
      return;
    }

    setState(() {
      _errorText = null;
      _isSent = true;
      _name = trimmed;
    });

    _controller.clear(); // доп: очистка поля после отправки
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Ваше имя',
            hintText: 'Например: Алмаз',
            prefixIcon: const Icon(Icons.person_outline),
            errorText: _errorText,
          ),
          onChanged: (value) {
            setState(() {
              _name = value;
              _isSent = false; // если начали печатать снова — убираем “Отправлено”
              _errorText = null;
            });
          },
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _send,
                icon: const Icon(Icons.send),
                label: const Text('Отправить'),
              ),
            ),
            const SizedBox(width: 10),

            // маленькая кастомизация: кнопка очистки
            IconButton(
              tooltip: 'Очистить',
              onPressed: () {
                setState(() {
                  _controller.clear();
                  _name = '';
                  _isSent = false;
                  _errorText = null;
                });
              },
              icon: Icon(Icons.clear, color: cs.primary),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Анимация появления текста после отправки
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: _isSent
              ? Container(
                  key: const ValueKey('sent'),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.green.withOpacity(0.35)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline, color: Colors.green),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Отправлено! Спасибо, $_name',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(key: ValueKey('empty')),
        ),
      ],
    );
  }
}
