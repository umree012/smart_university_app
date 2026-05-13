import 'package:flutter/material.dart';
import '../services/api_service.dart';

class TimetableFragment extends StatelessWidget {
  const TimetableFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: ApiService.getTimetable(1),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final data = snapshot.data ?? [];
        if (data.isEmpty) {
          return const Center(child: Text('No timetable found'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];
            return Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.teal,
                  child: Icon(Icons.schedule, color: Colors.white),
                ),
                title: Text(
                  item['course_title'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${item['day_name']}  |  ${item['start_time']} - ${item['end_time']}\nRoom: ${item['room_no']}  |  ${item['teacher_name']}',
                ),
                isThreeLine: true,
              ),
            );
          },
        );
      },
    );
  }
}