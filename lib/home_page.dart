import 'package:flutter/material.dart';
import 'quran/quran_page.dart';
import 'azkar/azkar_categories.dart';
import 'tasbeeh/tasbeeh_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // لا نعرض AppBar هنا لأن الـ MainScaffold يوفره، لكن عند فتح هذا Scaffold بشكل مستقل نترك AppBar
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          // Scroll عمودي للصفحة الرئيسية
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Row يحوي Text و TextField (مثال متطلب)
              Row(
                children: [
                  const Expanded(
                    child: Center(
                      child: Text(
                        'مرحبًا بك في تطبيق القرآن والأذكار',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ثلاث بطاقات: القرآن - الأذكار - المسبحة
              Column(
                children: [
                  _homeCard(
                    context,
                    title: 'القرآن الكريم',
                    subtitle: 'عرض السور والآيات ',
                    icon: Icons.menu_book,
                    color: Colors.blue.shade50,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranPage()));
                    },
                  ),
                  const SizedBox(height: 10),
                  _homeCard(
                    context,
                    title: 'الأذكار',
                    subtitle: 'تصنيفات الأذكار اليومية',
                    icon: Icons.mosque,
                    color: Colors.green.shade50,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const AzkarCategories()));
                    },
                  ),
                  const SizedBox(height: 10),
                  _homeCard(
                    context,
                    title: 'المسبحة',
                    subtitle: 'عداد التسبيح (يحفظ محلياً)',
                    icon: Icons.access_alarm,
                    color: Colors.orange.shade50,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const TasbeehPage()));
                    },
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // مثال على Container و Divider و Text
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [
                    Text('معلومات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('تطبيق الاذكار والقران الكريم هو لعرض سور القران الكريم وبعض الاذكار العامة كما يحتوي على مسبحة للتسبيح'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Divider(),
              const SizedBox(height: 10),

              // مثال على ListView داخل ارتفاع محدود
              SizedBox(
                height: 160,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _infoCard('مقروء', Icons.visibility, Colors.purple.shade50),
                    _infoCard('مشاركة', Icons.share, Colors.teal.shade50),
                    _infoCard('مفضلات', Icons.favorite_border, Colors.red.shade50),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }




  Widget _homeCard(BuildContext context,
      {required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required VoidCallback onTap
      })
  {
    return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(icon, size: 30),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(subtitle),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onTap,
              child: const Text('افتح'),
            ),
          ],
        ),
      );
  }







  Widget _infoCard(
      String title,
      IconData icon,
      Color color
      )
  {
    return Container(
      width: 140,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 36),
          const SizedBox(height: 8),
          Text(title),
        ],
      ),
    );
  }
}
