import 'package:flutter/material.dart';

class EventsTimeline extends StatelessWidget {
  const EventsTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final events = [
      _Event(
        time: '12:40:12',
        type: 'Motion',
        severity: 'info',
        message: 'Motion detected on ESP32 node near door',
      ),
      _Event(
        time: '12:39:02',
        type: 'Mode',
        severity: 'info',
        message: 'Mode changed to Track',
      ),
      _Event(
        time: '12:36:44',
        type: 'Health',
        severity: 'warn',
        message: 'Pi CPU spike to 78 percent for 3 seconds',
      ),
      _Event(
        time: '12:30:10',
        type: 'LED',
        severity: 'info',
        message: 'LED pattern set to heartbeat_ok',
      ),
      _Event(
        time: '12:25:55',
        type: 'System',
        severity: 'info',
        message: 'All nodes online',
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Events', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            SizedBox(
              height: 180,
              child: ListView.separated(
                itemCount: events.length,
                separatorBuilder: (_, __) => Divider(
                  color: theme.dividerColor.withOpacity(0.3),
                  height: 8,
                ),
                itemBuilder: (context, index) {
                  final e = events[index];
                  return _EventRow(event: e);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Event {
  final String time;
  final String type;
  final String severity;
  final String message;

  _Event({
    required this.time,
    required this.type,
    required this.severity,
    required this.message,
  });
}

class _EventRow extends StatelessWidget {
  final _Event event;

  const _EventRow({required this.event});

  Color _chipColor(BuildContext context) {
    switch (event.severity) {
      case 'warn':
        return Colors.orangeAccent;
      case 'error':
        return Colors.redAccent;
      default:
        return Theme.of(context).colorScheme.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          event.time,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
            fontSize: 12,
            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: _chipColor(context).withOpacity(0.12),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            event.type,
            style: theme.textTheme.labelLarge?.copyWith(fontSize: 11),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            event.message,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
          ),
        ),
      ],
    );
  }
}
