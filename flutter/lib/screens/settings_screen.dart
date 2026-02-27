import 'package:flutter/material.dart';
import '../models/app_state.dart';
import '../widgets/settings_panel.dart';

class SettingsScreen extends StatefulWidget {
  final AppState state;
  final VoidCallback onNotificationsToggle;
  final VoidCallback onEmailAlertsToggle;
  final VoidCallback onDailyDigestToggle;
  final VoidCallback onWeeklySummaryToggle;
  final ValueChanged<double> onVolumeChange;

  const SettingsScreen({
    Key? key,
    required this.state,
    required this.onNotificationsToggle,
    required this.onEmailAlertsToggle,
    required this.onDailyDigestToggle,
    required this.onWeeklySummaryToggle,
    required this.onVolumeChange,
  }) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          SettingsPanel(
            state: widget.state,
            onNotificationsToggle: widget.onNotificationsToggle,
            onEmailAlertsToggle: widget.onEmailAlertsToggle,
            onDailyDigestToggle: widget.onDailyDigestToggle,
            onWeeklySummaryToggle: widget.onWeeklySummaryToggle,
            onVolumeChange: widget.onVolumeChange,
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
