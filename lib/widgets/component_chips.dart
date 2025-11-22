import 'package:flutter/material.dart';

class ComponentChips extends StatelessWidget {
  final List<String> components;
  final EdgeInsetsGeometry padding;

  const ComponentChips({
    super.key,
    required this.components,
    this.padding = const EdgeInsets.all(8),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: components
            .map(
              (c) => Chip(
                label: Text(c),
                backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
              ),
            )
            .toList(),
      ),
    );
  }
}