import 'package:flutter/material.dart';
import 'models/app_state.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/gallery_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile & Settings',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late AppState _appState;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _appState = AppState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add New Item',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 32),
            ListTile(
              title: const Text('• Create Task'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Create Task')),
                );
              },
            ),
            ListTile(
              title: const Text('• Upload Photo'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Upload Photo')),
                );
              },
            ),
            ListTile(
              title: const Text('• Add Note'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Add Note')),
                );
              },
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.person), text: 'Profile'),
            Tab(icon: Icon(Icons.settings), text: 'Settings'),
            Tab(icon: Icon(Icons.photo), text: 'Gallery'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings')),
              );
            },
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ProfileScreen(
            state: _appState,
            onUsernameChanged: (value) {
              setState(() {
                _appState.username = value;
              });
            },
            onBioChanged: (value) {
              setState(() {
                _appState.bio = value;
              });
            },
          ),
          SettingsScreen(
            state: _appState,
            onNotificationsToggle: () {
              setState(() {
                _appState.notificationsEnabled = !_appState.notificationsEnabled;
              });
            },
            onEmailAlertsToggle: () {
              setState(() {
                _appState.emailAlertsEnabled = !_appState.emailAlertsEnabled;
              });
            },
            onDailyDigestToggle: () {
              setState(() {
                _appState.dailyDigestChecked = !_appState.dailyDigestChecked;
              });
            },
            onWeeklySummaryToggle: () {
              setState(() {
                _appState.weeklySummaryChecked = !_appState.weeklySummaryChecked;
              });
            },
            onVolumeChange: (value) {
              setState(() {
                _appState.volumeLevel = value;
              });
            },
          ),
          const GalleryScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showBottomSheet,
        child: const Icon(Icons.add),
      ),
    );
  }
}
