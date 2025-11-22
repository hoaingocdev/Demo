import 'package:flutter/material.dart';

class StepList extends StatelessWidget {
  final List<String> steps;

  const StepList({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('${index + 1}', style: Theme.of(context).textTheme.labelSmall),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(step)),
            ],
          ),
        );
      }),
    );
  }
}