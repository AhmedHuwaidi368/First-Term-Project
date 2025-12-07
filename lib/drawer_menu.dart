import 'package:flutter/material.dart';
import 'quran/quran_page.dart';
import 'azkar/azkar_categories.dart';
import 'tasbeeh/tasbeeh_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header باستخدام Stack (صورة + اسم التطبيق)
            Stack(
              children: [
                Container(
                  height: 140,
                  width: double.infinity,
                  color: Colors.blue.shade700,
                ),
                Positioned(
                  left: 16,
                  top: 20,
                  child: Row(
                    children: [
                      const Icon(Icons.book, color: Colors.white, size: 36),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Quran & Azkar',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('تطبيق بسيط بدون قاعدة بيانات',
                              style: TextStyle(color: Colors.white70)),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),

            // عناصر القائمة
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('الرئيسية'),
              // subtitle: Text('الذهاب للصفحة الرئيسية'),
              // trailing: Icon(Icons.ice_skating),
              onTap: () {
                Navigator.pop(context);
                // نرجع إلى الصفحة الرئيسية
              },
            ),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.menu_book),
              title: const Text('سور القرآن'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const QuranPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.mosque),
              title: const Text('الأذكار'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AzkarCategories()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_alarm),
              title: const Text('المسبحة'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TasbeehPage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
