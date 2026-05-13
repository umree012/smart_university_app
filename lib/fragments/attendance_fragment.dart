import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AttendanceFragment extends StatelessWidget {
  const AttendanceFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: ApiService.getAttendance(1),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final data = snapshot.data ?? [];
        if (data.isEmpty) {
          return const Center(child: Text('No attendance records found'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];
            final percentage = double.tryParse(item['percentage'].toString()) ?? 0;
            return Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: percentage >= 75 ? Colors.green : Colors.red,
                  child: Text(
                    '${percentage.toStringAsFixed(0)}%',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                title: Text(
                  item['course_title'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  'Code: ${item['course_code']}\nAttended: ${item['attended_classes']} / ${item['total_classes']} classes',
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