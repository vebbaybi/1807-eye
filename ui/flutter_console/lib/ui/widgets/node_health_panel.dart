import 'package:flutter/material.dart';

class NodeHealthPanel extends StatelessWidget {
  const NodeHealthPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Node health', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            const Column(
              children: [
                _NodeHealthCard(
                  name: 'ESP32-CAM',
                  status: 'OK',
                  detail: 'MJPEG 640x480 15 fps',
                ),
                _NodeHealthCard(
                  name: 'Raspberry Pi',
                  status: 'OK',
                  detail: 'CPU 18%  RAM 34%',
                ),
                _NodeHealthCard(
                  name: 'LED node',
                  status: 'OK',
                  detail: 'Pattern heartbeat_ok',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NodeHealthCard extends StatelessWidget {
  final String name;
  final String status;
  final String detail;

  const _NodeHealthCard({
    required this.name,
    required this.status,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOk = status.toLowerCase() == 'ok';
    final color = isOk ? Colors.greenAccent : Colors.orangeAccent;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: theme.cardTheme.color?.withOpacity(0.7),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: theme.textTheme.labelLarge),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: color.withOpacity(0.2),
            ),
            child: Text(
              status,
              style: theme.textTheme.labelLarge?.copyWith(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
