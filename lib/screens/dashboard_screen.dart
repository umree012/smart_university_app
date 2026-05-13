import 'package:flutter/material.dart';
import '../fragments/attendance_fragment.dart';
import '../fragments/timetable_fragment.dart';
import '../fragments/assignments_fragment.dart';
import '../fragments/events_fragment.dart';
import '../fragments/cafeteria_fragment.dart';
import '../fragments/announcements_fragment.dart';
import '../fragments/chatbot_fragment.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  final List<Widget> fragments = const [
    AttendanceFragment(),
    TimetableFragment(),
    AssignmentsFragment(),
    EventsFragment(),
    CafeteriaFragment(),
    AnnouncementsFragment(),
    ChatbotFragment(),
  ];

  final List<String> titles = const [
    'Attendance',
    'Timetable',
    'Assignments',
    'Events',
    'Cafeteria',
    'Announcements',
    'AI Chatbot',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: fragments,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.check_circle), label: 'Attendance'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Timetable'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'Cafe'),
          BottomNavigationBarItem(icon: Icon(Icons.campaign), label: 'Notice'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: 'AI'),
        ],
      ),
    );
  }
}