/// Name: Saad Ahsan
/// Roll No: 2380278
/// App: NovaDesk Workspace

import 'package:flutter/material.dart';

void main() {
  runApp(const NovaDeskApp());
}

const String companyName = "NovaDesk Workspace";

class NovaDeskApp extends StatelessWidget {
  const NovaDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: companyName,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: const ResponsiveHome(),
    );
  }
}

class ResponsiveHome extends StatefulWidget {
  const ResponsiveHome({super.key});

  @override
  State<ResponsiveHome> createState() => _ResponsiveHomeState();
}

class _ResponsiveHomeState extends State<ResponsiveHome> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardScreen(),
    ProjectsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWide = constraints.maxWidth > 800;

        return Scaffold(
          appBar: AppBar(title: const Text(companyName)),
          drawer: isWide
              ? null
              : Drawer(
                  child: SideMenu(
                    selectedIndex: selectedIndex,
                    onSelect: (i) {
                      setState(() => selectedIndex = i);
                      Navigator.pop(context);
                    },
                  ),
                ),
          body: Row(
            children: [
              if (isWide)
                SizedBox(
                  width: 260,
                  child: SideMenu(
                    selectedIndex: selectedIndex,
                    onSelect: (i) {
                      setState(() => selectedIndex = i);
                    },
                  ),
                ),
              Expanded(child: pages[selectedIndex]),
            ],
          ),
        );
      },
    );
  }
}

/// ----------------------------
/// SIDE MENU
/// ----------------------------
class SideMenu extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelect;

  const SideMenu({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade100,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.blue],
              ),
            ),
            child: Row(
              children: const [
                CircleAvatar(radius: 22, child: Icon(Icons.business)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    companyName,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          buildTile(Icons.dashboard, "Dashboard", 0),
          buildTile(Icons.folder_copy, "Projects", 1),
          buildTile(Icons.settings, "Settings", 2),
        ],
      ),
    );
  }

  Widget buildTile(IconData icon, String text, int index) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      selected: selectedIndex == index,
      selectedTileColor: Colors.deepPurple.shade100,
      onTap: () => onSelect(index),
    );
  }
}

/// ----------------------------
/// DASHBOARD
/// ----------------------------
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int gridCount = MediaQuery.of(context).size.width > 900 ? 4 : 2;

    return Column(
      children: [
        headerBanner("Team Workspace Overview"),
        Expanded(
          child: GridView.count(
            crossAxisCount: gridCount,
            padding: const EdgeInsets.all(16),
            children: const [
              StatCard("Active Projects", "12", Icons.work),
              StatCard("Team Members", "18", Icons.people),
              StatCard("Daily Tasks", "27", Icons.task),
              StatCard("Deadlines", "4", Icons.timer),
            ],
          ),
        ),
      ],
    );
  }
}

/// ----------------------------
/// PROJECTS
/// ----------------------------
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        headerBanner("Company Projects"),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 6,
            itemBuilder: (context, index) {
              return Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.folder)),
                  title: Text("Project ${index + 1}"),
                  subtitle: const Text("Status: In Development"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// ----------------------------
/// SETTINGS
/// ----------------------------
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        headerBanner("Application Settings"),
        SwitchListTile(
          title: const Text("Enable Notifications"),
          value: notifications,
          onChanged: (val) {
            setState(() {
              notifications = val;
            });
          },
        ),
      ],
    );
  }
}

/// ----------------------------
/// HEADER
/// ----------------------------
Widget headerBanner(String text) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(30),
    decoration: const BoxDecoration(
      gradient: LinearGradient(colors: [Colors.deepPurple, Colors.blue]),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

/// ----------------------------
/// STAT CARD
/// ----------------------------
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const StatCard(this.title, this.value, this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 35, color: Colors.deepPurple),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(title),
          ],
        ),
      ),
    );
  }
}
