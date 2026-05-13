import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // For Android Emulator use 10.0.2.2
  // For Physical Device replace with your PC IP like 192.168.1.5
  static const String baseUrl = 'http://localhost:3000';

  static Future<List<dynamic>> getAttendance(int studentId) async {
    final res = await http.get(Uri.parse('$baseUrl/api/attendance/$studentId'));
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Failed to load attendance');
  }

  static Future<List<dynamic>> getTimetable(int studentId) async {
    final res = await http.get(Uri.parse('$baseUrl/api/timetable/$studentId'));
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Failed to load timetable');
  }

  static Future<List<dynamic>> getAssignments(int studentId) async {
    final res = await http.get(Uri.parse('$baseUrl/api/assignments/$studentId'));
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Failed to load assignments');
  }

  static Future<List<dynamic>> getEvents() async {
    final res = await http.get(Uri.parse('$baseUrl/api/events'));
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Failed to load events');
  }

  static Future<List<dynamic>> getCafeteriaMenu() async {
    final res = await http.get(Uri.parse('$baseUrl/api/cafeteria/menu'));
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Failed to load menu');
  }

  static Future<Map<String, dynamic>> placeOrder(
      int studentId, String itemName, int quantity, double totalPrice) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/cafeteria/order'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'student_id': studentId,
        'item_name': itemName,
        'quantity': quantity,
        'total_price': totalPrice,
      }),
    );
    if (res.statusCode == 201) return jsonDecode(res.body);
    throw Exception('Failed to place order');
  }

  static Future<List<dynamic>> getAnnouncements(int studentId) async {
    final res = await http.get(Uri.parse('$baseUrl/api/announcements/$studentId'));
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Failed to load announcements');
  }

  static Future<Map<String, dynamic>> askChatbot(String question) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/chatbot/ask'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'question': question}),
    );
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Failed to ask chatbot');
  }
}