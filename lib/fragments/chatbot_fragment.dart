import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';

class ChatbotFragment extends StatefulWidget {
  const ChatbotFragment({super.key});

  @override
  State<ChatbotFragment> createState() => _ChatbotFragmentState();
}

class _ChatbotFragmentState extends State<ChatbotFragment> {
  final controller = TextEditingController();
  Map<String, dynamic>? botResponse;
  bool loading = false;

  Future<void> ask() async {
    if (controller.text.trim().isEmpty) return;
    setState(() { loading = true; botResponse = null; });
    try {
      final result = await ApiService.askChatbot(controller.text.trim());
      setState(() { botResponse = result; loading = false; });
    } catch (e) {
      setState(() { loading = false; });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Ask about software, web or mobile development',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.smart_toy),
            ),
            onSubmitted: (_) => ask(),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: const Text('Ask AI Chatbot'),
              onPressed: ask,
            ),
          ),
          const SizedBox(height: 10),
          if (loading) const CircularProgressIndicator(),
          if (botResponse != null)
            Expanded(
              child: ListView(
                children: [
                  Card(
                    color: Colors.teal[50],
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        botResponse!['answer'] ?? '',
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (botResponse!['imageUrl'] != null)
                    ElevatedButton.icon(
                      icon: const Icon(Icons.image),
                      label: const Text('View Image'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                      onPressed: () => openUrl(botResponse!['imageUrl']),
                    ),
                  const SizedBox(height: 6),
                  if (botResponse!['pdfUrl'] != null)
                    ElevatedButton.icon(
                      icon: const Icon(Icons.picture_as_pdf),
                      label: const Text('Download PDF'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () => openUrl(botResponse!['pdfUrl']),
                    ),
                  const SizedBox(height: 6),
                  if (botResponse!['wordUrl'] != null)
                    ElevatedButton.icon(
                      icon: const Icon(Icons.description),
                      label: const Text('Download Word Document'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                      onPressed: () => openUrl(botResponse!['wordUrl']),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}