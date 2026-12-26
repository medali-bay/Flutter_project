import 'package:material_ui/material_ui.dart';

import 'screens/timer_screen.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';
import 'services/storage_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  int currentIndex = 0;

  bool darkMode = false;
  bool loading = true;
  bool error = false;

  int focusTime = 25;
  int shortBreak = 5;
  int longBreak = 15;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      loading = true;
      error = false;
    });

    try {
      await StorageService.init();

      if (!mounted) return;

      setState(() {
        focusTime = StorageService.getFocus();
        shortBreak = StorageService.getShortBreak();
        longBreak = StorageService.getLongBreak();
        darkMode = StorageService.getDarkMode();
        loading = false;
      });

    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = true;
        loading = false;
      });
    }
  }

  void updateSettings() {
    setState(() {
      focusTime = StorageService.getFocus();
      shortBreak = StorageService.getShortBreak();
      longBreak = StorageService.getLongBreak();
      darkMode = StorageService.getDarkMode();
    });
  }

  void refreshHistory() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'FocusTimer',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),

      themeMode: darkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      home: Scaffold(

        appBar: AppBar(
          title: const Text('FocusTimer'),
          centerTitle: true,
        ),

        body: loading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : error
                ? Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        const Text("Error loading data"),

                        ElevatedButton(
                          onPressed: loadData,
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  )
                : IndexedStack(
                    index: currentIndex,
                    children: [

                      TimerScreen(
                        focusTime: focusTime,
                        shortBreak: shortBreak,
                        longBreak: longBreak,
                        onSessionSaved: refreshHistory,
                      ),

                      HistoryScreen(),

                      SettingsScreen(
                        onSettingsChanged: updateSettings,
                      ),

                    ],
                  ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,

          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          items: const [

            BottomNavigationBarItem(
              icon: Icon(Icons.timer),
              label: 'Timer',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'History',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),

          ],
        ),
      ),
    );
  }
}