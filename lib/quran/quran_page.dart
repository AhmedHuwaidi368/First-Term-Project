import 'package:flutter/material.dart';
import 'surah_list.dart';
import 'surah_view.dart';

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سور القرآن')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // مثال على SingleChildScrollView أفقي لعرض علامات تصفية أو سيرة
            SizedBox(
              height: 60,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _chip('كل السور'),
                    _chip('سور مدنية'),
                    _chip('سور مكية'),
                    _chip('المفضلة'),
                  ],
                ),
              ),
            ),
            const Divider(),

            // ListView للسور
            Expanded(
              child: ListView.separated(
                itemCount: surahList.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final surah = surahList[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text('${surah['id']}')),
                    title: Text(surah['name'], style: const TextStyle(fontSize: 20)),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(               // نفس واجب  تمرير القيم الى الصفحة الثانية
                          builder: (_) => SurahView(
                            surahName: surah['name'],
                            index: index,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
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
