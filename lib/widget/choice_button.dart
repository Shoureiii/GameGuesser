import 'package:flutter/material.dart';

class ChoiceButton extends StatelessWidget {
  final String title;
  final bool hasAnswered;
  final bool isCorrectAnswer;
  final bool isSelected;
  final VoidCallback onPressed;

  const ChoiceButton({
    super.key,
    required this.title,
    required this.hasAnswered,
    required this.isCorrectAnswer,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = const Color(0xFF242430);
    Color foregroundColor = Colors.white;
    IconData? trailingIcon;

    if (hasAnswered) {
      if (isCorrectAnswer) {
        backgroundColor = const Color(0xFF1F5A3A);
        trailingIcon = Icons.check_circle;
      } else if (isSelected) {
        backgroundColor = const Color(0xFF6B2A2A);
        trailingIcon = Icons.cancel;
      } else {
        foregroundColor = Colors.white54;
      }
    }

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            disabledBackgroundColor: backgroundColor,
            disabledForegroundColor: foregroundColor,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(16),
          ),
          onPressed: hasAnswered ? null : onPressed,
          child: Row(
            children: [
              Expanded(child: Text(title)),
              if (trailingIcon != null) Icon(trailingIcon, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
