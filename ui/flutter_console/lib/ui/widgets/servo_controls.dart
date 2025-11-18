import 'package:flutter/material.dart';

class ServoControls extends StatelessWidget {
  const ServoControls({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Servos', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Center(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [_servoButton(context, Icons.keyboard_arrow_up)],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _servoButton(context, Icons.keyboard_arrow_left),
                      const SizedBox(width: 8),
                      _servoButton(context, Icons.radio_button_checked),
                      const SizedBox(width: 8),
                      _servoButton(context, Icons.keyboard_arrow_right),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _servoButton(context, Icons.keyboard_arrow_down),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton(onPressed: () {}, child: const Text('Center')),
                OutlinedButton(onPressed: () {}, child: const Text('Preset A')),
                OutlinedButton(onPressed: () {}, child: const Text('Preset B')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _servoButton(BuildContext context, IconData icon) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 40,
      height: 40,
      child: FilledButton(
        style: FilledButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
          backgroundColor: theme.colorScheme.primary.withOpacity(0.9),
        ),
        onPressed: () {},
        child: Icon(icon, size: 22),
      ),
    );
  }
}
