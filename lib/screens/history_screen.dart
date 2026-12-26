import 'package:material_ui/material_ui.dart';

import '../models/session.dart';
import '../services/storage_service.dart';

class HistoryScreen extends StatelessWidget {

  const HistoryScreen({super.key});

  // Calculate today's focus time
  int calculateToday(List<Session> sessions) {

    int total = 0;

    DateTime today = DateTime.now();

    for (Session session in sessions) {

      DateTime date = DateTime.parse(session.date);

      if (date.year == today.year &&
          date.month == today.month &&
          date.day == today.day) {

        total += session.duration;
      }
    }

    return total;
  }

  // Format session date
  String formatDate(String date) {

    DateTime time = DateTime.parse(date);

    String hour = time.hour.toString().padLeft(2, '0');

    String minute =
        time.minute.toString().padLeft(2, '0');

    return "${time.day}/${time.month}/${time.year}"
        " - $hour:$minute";
  }

  @override
  Widget build(BuildContext context) {

    List<Session> sessions =
        StorageService.getSessions();

    int todayTotal = calculateToday(sessions);

    return Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "History",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          // Statistics
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.timer,
                size: 35,
                color: Colors.indigo,
              ),

              title: const Text("Today's Focus Time"),

              subtitle: Text(
                "$todayTotal minutes",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.check_circle,
                size: 35,
                color: Colors.green,
              ),

              title: const Text("Total Sessions"),

              subtitle: Text(
                "${sessions.length}",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Completed Sessions",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Empty state or history
          Expanded(
            child: sessions.isEmpty

                ? const Center(
                    child: Text(
                      "No completed sessions yet",
                    ),
                  )

                : ListView.builder(
                    itemCount: sessions.length,

                    itemBuilder: (context, index) {

                      Session session = sessions[index];

                      return Card(
                        child: ListTile(

                          leading: const Icon(
                            Icons.check_circle_outline,
                            color: Colors.green,
                          ),

                          title: Text(
                            "${session.duration} minutes",
                          ),

                          subtitle: Text(
                            formatDate(session.date),
                          ),

                        ),
                      );
                    },
                  ),
          ),

        ],
      ),
    );
  }
}