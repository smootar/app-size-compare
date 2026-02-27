import 'package:flutter/material.dart';
import '../models/app_state.dart';

class SettingsPanel extends StatelessWidget {
  final AppState state;
  final VoidCallback onNotificationsToggle;
  final VoidCallback onEmailAlertsToggle;
  final VoidCallback onDailyDigestToggle;
  final VoidCallback onWeeklySummaryToggle;
  final ValueChanged<double> onVolumeChange;

  const SettingsPanel({
    Key? key,
    required this.state,
    required this.onNotificationsToggle,
    required this.onEmailAlertsToggle,
    required this.onDailyDigestToggle,
    required this.onWeeklySummaryToggle,
    required this.onVolumeChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Settings Panel',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Notifications Switch
                  Row(
                    children: [
                      const Icon(Icons.notifications, size: 24),
                      const SizedBox(width: 12),
                      const Text('Notifications'),
                      const Spacer(),
                      Switch(
                        value: state.notificationsEnabled,
                        onChanged: (_) => onNotificationsToggle(),
                      ),
                    ],
                  ),
                  const Divider(),

                  // Email Alerts Switch
                  Row(
                    children: [
                      const Icon(Icons.email, size: 24),
                      const SizedBox(width: 12),
                      const Text('Email Alerts'),
                      const Spacer(),
                      Switch(
                        value: state.emailAlertsEnabled,
                        onChanged: (_) => onEmailAlertsToggle(),
                      ),
                    ],
                  ),
                  const Divider(),

                  // Daily Digest Checkbox
                  Row(
                    children: [
                      Checkbox(
                        value: state.dailyDigestChecked,
                        onChanged: (_) => onDailyDigestToggle(),
                      ),
                      const Text('Daily Digest'),
                    ],
                  ),

                  // Weekly Summary Checkbox
                  Row(
                    children: [
                      Checkbox(
                        value: state.weeklySummaryChecked,
                        onChanged: (_) => onWeeklySummaryToggle(),
                      ),
                      const Text('Weekly Summary'),
                    ],
                  ),
                  const Divider(),

                  // Volume Slider
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.volume_up, size: 24),
                          const SizedBox(width: 12),
                          const Text('Volume'),
                          const Spacer(),
                          Text(
                            '${state.volumeLevel.round()}%',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Slider(
                        value: state.volumeLevel,
                        min: 0,
                        max: 100,
                        onChanged: onVolumeChange,
                      ),
                    ],
                  ),
                  const Divider(),

                  // Storage Progress Bar
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.storage, size: 24),
                          const SizedBox(width: 12),
                          const Text('Storage Used'),
                          const Spacer(),
                          const Text(
                            '65%',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const LinearProgressIndicator(
                        value: 0.65,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
