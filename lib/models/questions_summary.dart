import 'package:flutter/material.dart';

class QuestionsSummary extends StatelessWidget {
  final List<Map<String, Object>> summaryData;
  final TextStyle textStyle; // Added textStyle parameter

  const QuestionsSummary(
    this.summaryData, {
    super.key,
    this.textStyle = const TextStyle(color: Colors.black), // Default style if none is provided
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: summaryData.map((data) {
        return Row(
          children: [
            Expanded(
              child: Text(
                'Q${data['question_index'] }: ${data['question']}',
                style: textStyle, // Apply custom textStyle
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Your answer: ${data['user_answer']}',
                style: textStyle, // Apply custom textStyle
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Correct answer: ${data['correct_answer']}',
                style: textStyle, // Apply custom textStyle
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
