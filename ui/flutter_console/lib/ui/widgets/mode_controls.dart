import 'package:flutter/material.dart';

class ModeControls extends StatelessWidget {
  const ModeControls({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const activeMode = 'Track';

    final modes = <String>['Idle', 'Scan', 'Track', 'Record on motion'];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Modes', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: modes.map((mode) {
                final selected = mode == activeMode;
                return ChoiceChip(
                  label: Text(mode),
                  selected: selected,
                  onSelected: (_) {},
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
