import 'package:flutter/material.dart';
import '../models/app_state.dart';
import '../widgets/profile_card.dart';
import '../widgets/activity_list.dart';

class ProfileScreen extends StatelessWidget {
  final AppState state;
  final Function(String) onUsernameChanged;
  final Function(String) onBioChanged;

  const ProfileScreen({
    Key? key,
    required this.state,
    required this.onUsernameChanged,
    required this.onBioChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ProfileCard(
            onEditClick: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit Profile clicked')),
              );
            },
            onShareClick: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Share clicked')),
              );
            },
          ),
          const Divider(indent: 16, endIndent: 16),
          const ActivityList(),
          const SizedBox(height: 16),

          // User Preferences Form
          Card(
            margin: const EdgeInsets.all(16),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'User Preferences Form',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: TextEditingController(text: state.username),
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: onUsernameChanged,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: TextEditingController(text: state.bio),
                    decoration: const InputDecoration(
                      labelText: 'Bio',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                    onChanged: onBioChanged,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Profile updated!')),
                        );
                      },
                      child: const Text('Update'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
