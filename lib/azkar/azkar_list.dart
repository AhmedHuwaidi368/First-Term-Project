import 'package:flutter/material.dart';
import 'azkar_data.dart';

class AzkarListPage extends StatelessWidget {
  final String category;

  const AzkarListPage({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    final List<String>? items = azkarData[category];

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: items == null
          ? const Center(child: Text('لا توجد بيانات'))
          : Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          // Scroll عمودي: يسمح بمحتوى طويل
          child: Column(
            children: [
              // مثال: TextFormField مع Container فوق القائمة
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Form(
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'ملاحظة للذكر (اختياري)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.save),
                            label: const Text('حفظ ملاحظة'),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: () {},
                            child: const Text('مشاركة'),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, i) {
                  return ListTile(
                    leading: CircleAvatar(child: Text('${i + 1}')),
                    title: Text(items[i]),
                    trailing: IconButton(
                      icon: const Icon(Icons.bookmark_border),
                      onPressed: () {},
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
