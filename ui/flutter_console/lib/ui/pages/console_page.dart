import 'package:flutter/material.dart';
import '../widgets/camera_panel.dart';
import '../widgets/node_health_panel.dart';
import '../widgets/mode_controls.dart';
import '../widgets/camera_controls.dart';
import '../widgets/servo_controls.dart';
import '../widgets/events_timeline.dart';

class ConsolePage extends StatelessWidget {
  const ConsolePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('1807 EYE'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.limeAccent,
                  ),
                ),
                const SizedBox(width: 8),
                Text('System OK', style: theme.textTheme.labelLarge),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: isWide
                  ? const Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              CameraPanel(
                                title: 'Camera',
                                modeLabel: 'Track',
                                profileLabel: 'Profile: Medium',
                                connectionLabel: 'Streaming',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: Column(
                            children: [
                              NodeHealthPanel(),
                              ModeControls(),
                              CameraControls(),
                              ServoControls(),
                            ],
                          ),
                        ),
                      ],
                    )
                  : ListView(
                      children: const [
                        CameraPanel(
                          title: 'Camera',
                          modeLabel: 'Track',
                          profileLabel: 'Profile: Medium',
                          connectionLabel: 'Streaming',
                        ),
                        NodeHealthPanel(),
                        ModeControls(),
                        CameraControls(),
                        ServoControls(),
                      ],
                    ),
            ),
            const SizedBox(height: 8),
            const SizedBox(height: 210, child: EventsTimeline()),
          ],
        ),
      ),
    );
  }
}
