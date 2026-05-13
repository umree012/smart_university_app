import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AssignmentsFragment extends StatelessWidget {
  const AssignmentsFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: ApiService.getAssignments(1),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final data = snapshot.data ?? [];
        if (data.isEmpty) {
          return const Center(child: Text('No assignments found'));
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
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.assignment, color: Colors.white),
                ),
                title: Text(
                  item['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${item['course_title']}\nDue: ${item['due_date']}',
                ),
                isThreeLine: true,
                trailing: Chip(
                  label: Text(
                    item['status'],
                    style: const TextStyle(color: Colors.white, fontSize: 11),
                  ),
                  backgroundColor: item['status'] == 'Pending' ? Colors.red : Colors.green,
                ),
              ),
            );
          },
        );
      },
    );
  }
}