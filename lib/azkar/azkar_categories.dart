import 'package:flutter/material.dart';
import 'azkar_list.dart';
import 'azkar_data.dart';

class AzkarCategories extends StatelessWidget {
  const AzkarCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأذكار')),
      body: Column(
        children: [
          // TextField كمثال إدخال لبحث بسيط
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ابحث عن ذكر...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),

          // SingleChildScrollView أفقي لعرض بطاقات قصيرة
          SizedBox(
            height: 90,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _chip('أذكار الصباح'),
                  _chip('أذكار المساء'),
                  _chip('أذكار النوم'),
                  _chip('أذكار المسجد'),
                ],
              ),
            ),
          ),

          const Divider(),

          // قائمة تصنيفات (ListView)
          Expanded(
            child: ListView.separated(
              itemCount: azkarCategories.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final cat = azkarCategories[index];
                return ListTile(
                  leading: const Icon(Icons.category),
                  title: Text(cat),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AzkarListPage(category: cat)),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _chip(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.blue, width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.blue[800],
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
