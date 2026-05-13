import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CafeteriaFragment extends StatefulWidget {
  const CafeteriaFragment({super.key});

  @override
  State<CafeteriaFragment> createState() => _CafeteriaFragmentState();
}

class _CafeteriaFragmentState extends State<CafeteriaFragment> {
  String? orderMessage;
  bool ordering = false;

  Future<void> placeOrder(String itemName, double price) async {
    setState(() { ordering = true; orderMessage = null; });
    try {
      final result = await ApiService.placeOrder(1, itemName, 1, price);
      setState(() {
        orderMessage = '✅ ${result['message']}';
        ordering = false;
      });
    } catch (e) {
      setState(() {
        orderMessage = '❌ Order failed. Try again.';
        ordering = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (orderMessage != null)
          Container(
            width: double.infinity,
            color: orderMessage!.contains('✅') ? Colors.green[100] : Colors.red[100],
            padding: const EdgeInsets.all(12),
            child: Text(
              orderMessage!,
              style: TextStyle(
                color: orderMessage!.contains('✅') ? Colors.green[800] : Colors.red[800],
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        if (ordering) const LinearProgressIndicator(),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
            future: ApiService.getCafeteriaMenu(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              final data = snapshot.data ?? [];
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
                        backgroundColor: Colors.deepOrange,
                        child: Icon(Icons.fastfood, color: Colors.white),
                      ),
                      title: Text(
                        item['item_name'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('Category: ${item['category']}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'PKR ${item['price']}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () => placeOrder(
                              item['item_name'],
                              double.parse(item['price'].toString()),
                            ),
                            child: const Text('Order'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}