import 'package:flutter/material.dart';
import 'package:quran_azkar_application/quran/quran_page.dart';
import 'azkar/azkar_categories.dart';
import 'home_page.dart';
import 'drawer_menu.dart';

void main() {
  runApp(const QuranAzkarApp());
}

class QuranAzkarApp extends StatelessWidget {
  const QuranAzkarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quran & Azkar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // استخدمت خط افتراضي. يمكنك إضافة خط عربي إذا رغبت لاحقًا.
      ),
      home: const MainScaffold(),
    );
  }
}

// Scaffold أساسي يضم BottomNavigationBar والتنقل الأساسي بين الشاشات
class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    QuranPage(),
    AzkarCategories()
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(), // Drawer منفصل في ملف drawer_menu.dart
      appBar: AppBar(
        title: const Text('Quran & Azkar'),
        centerTitle: true,
      ),
      body: _pages[_selectedIndex], // الصفحة الأساسية تظهر دائمًا، والتنقل الرئيسي داخلها
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index){
          setState(() {
            _selectedIndex=index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'القرآن',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mosque),
            label: 'الأذكار',
          ),
        ],
      ),
    );
  }
}
