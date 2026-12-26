import 'package:material_ui/material_ui.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {

  final VoidCallback onSettingsChanged;

  const SettingsScreen({
    super.key,
    required this.onSettingsChanged,
  });

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  int focusTime = 25;
  int shortBreak = 5;
  int longBreak = 15;

  bool darkMode = false;

  @override
  void initState() {
    super.initState();

    focusTime = StorageService.getFocus();
    shortBreak = StorageService.getShortBreak();
    longBreak = StorageService.getLongBreak();
    darkMode = StorageService.getDarkMode();
  }

  // Save settings
  Future<void> saveSettings() async {
    try {
      await StorageService.saveSettings(
        focusTime,
        shortBreak,
        longBreak,
        darkMode,
      );

      if (!mounted) return;

      widget.onSettingsChanged();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Settings saved successfully"),
        ),
      );

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Error saving settings"),
          action: SnackBarAction(
            label: "Retry",
            onPressed: saveSettings,
          ),
        ),
      );
    }
  }

  // Reusable duration widget
  Widget durationTile(
    String title,
    IconData icon,
    int value,
    Function(int) onChanged,
  ) {
    return ListTile(
      leading: Icon(icon),

      title: Text(title),

      subtitle: Text("$value minutes"),

      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          IconButton(
            icon: const Icon(Icons.remove),

            onPressed: () {
              if (value > 1) {
                onChanged(value - 1);
              }
            },
          ),

          IconButton(
            icon: const Icon(Icons.add),

            onPressed: () {
              if (value < 90) {
                onChanged(value + 1);
              }
            },
          ),

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [

        const Text(
          "Settings",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 25),

        durationTile(
          "Focus Time",
          Icons.timer,
          focusTime,
          (value) {
            setState(() {
              focusTime = value;
            });
          },
        ),

        const Divider(),

        durationTile(
          "Short Break",
          Icons.coffee,
          shortBreak,
          (value) {
            setState(() {
              shortBreak = value;
            });
          },
        ),

        const Divider(),

        durationTile(
          "Long Break",
          Icons.weekend,
          longBreak,
          (value) {
            setState(() {
              longBreak = value;
            });
          },
        ),

        const Divider(),

        SwitchListTile(
          secondary: const Icon(Icons.dark_mode),

          title: const Text("Dark Mode"),

          value: darkMode,

          onChanged: (value) {
            setState(() {
              darkMode = value;
            });
          },
        ),

        const SizedBox(height: 30),

        ElevatedButton(
          onPressed: saveSettings,
          child: const Text("Save Settings"),
        ),

      ],
    );
  }
}