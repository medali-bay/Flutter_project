import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../models/session.dart';
import '../services/storage_service.dart';

class TimerScreen extends StatefulWidget {

  final int focusTime;
  final int shortBreak;
  final int longBreak;
  final VoidCallback onSessionSaved;

  const TimerScreen({
    super.key,
    required this.focusTime,
    required this.shortBreak,
    required this.longBreak,
    required this.onSessionSaved,
  });

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {

  // Variables
  late int remainingSeconds;
  late int totalSeconds;

  Timer? timer;

  String mode = "Focus Time";
  int sessionCount = 0;

  // Initialize timer
  @override
  void initState() {
    super.initState();

    totalSeconds = widget.focusTime * 60;
    remainingSeconds = totalSeconds;
  }

  // Update timer when settings change
  @override
  void didUpdateWidget(TimerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (timer?.isActive != true &&
        remainingSeconds == totalSeconds) {
      updateDuration();
    }
  }

  // Update duration according to mode
  void updateDuration() {
    if (mode == "Focus Time") {
      totalSeconds = widget.focusTime * 60;
    } else if (mode == "Short Break") {
      totalSeconds = widget.shortBreak * 60;
    } else {
      totalSeconds = widget.longBreak * 60;
    }

    remainingSeconds = totalSeconds;
  }

  // Start timer
  void startTimer() {
    if (timer?.isActive == true) return;

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        setState(() {
          remainingSeconds--;

          if (remainingSeconds == 0) {
            switchMode();
          }
        });
      },
    );
  }

  // Pause timer
  void pauseTimer() {
    timer?.cancel();
  }

  // Reset timer
  void resetTimer() {
    timer?.cancel();

    setState(() {
      updateDuration();
    });
  }

  // Save completed session
  Future<void> saveSession() async {

    Session session = Session(
      duration: totalSeconds ~/ 60,
      date: DateTime.now().toIso8601String(),
    );

    try {
      await StorageService.saveSession(session);

      if (!mounted) return;

      widget.onSessionSaved();

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error saving session"),
        ),
      );
    }
  }

  // Automatic switching
  void switchMode() {

    if (mode == "Focus Time") {

      saveSession();
      sessionCount++;

      if (sessionCount % 4 == 0) {
        mode = "Long Break";
      } else {
        mode = "Short Break";
      }

    } else {
      mode = "Focus Time";
    }

    updateDuration();
  }

  // Convert seconds to MM:SS
  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int rest = seconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${rest.toString().padLeft(2, '0')}';
  }

  // Stop timer when widget is destroyed
  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // User interface
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Title
            Text(
              mode,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              "Completed sessions: $sessionCount",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 40),

            // Circular timer
            Stack(
              alignment: Alignment.center,
              children: [

                SizedBox(
                  width: 250,
                  height: 250,

                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 1,
                      end: remainingSeconds / totalSeconds,
                    ),

                    duration: const Duration(
                      milliseconds: 500,
                    ),

                    builder: (context, value, child) {
                      return CircularProgressIndicator(
                        value: value,
                        strokeWidth: 12,
                        color: mode == "Focus Time"
                            ? Colors.indigo
                            : Colors.green,
                        backgroundColor: Colors.indigo.shade100,
                      );
                    },
                  ),
                ),

                // Countdown text
                Text(
                  formatTime(remainingSeconds),
                  style: const TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 40),

            // Control buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // Start button
                IconButton(
                  onPressed: startTimer,
                  icon: const Icon(Icons.play_arrow),
                  iconSize: 45,
                  color: Colors.green,
                ),

                const SizedBox(width: 20),

                // Pause button
                IconButton(
                  onPressed: pauseTimer,
                  icon: const Icon(Icons.pause),
                  iconSize: 45,
                  color: Colors.orange,
                ),

                const SizedBox(width: 20),

                // Reset button
                IconButton(
                  onPressed: resetTimer,
                  icon: const Icon(Icons.refresh),
                  iconSize: 45,
                  color: Colors.red,
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}