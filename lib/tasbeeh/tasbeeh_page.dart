import 'package:flutter/material.dart';

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {

  int _subhanAllahCount = 0;
  int _alhamduLillahCount = 0;
  int _allahuAkbarCount = 0;

  final int _maxCount = 33;


  void _resetAll() {
    setState(() {
      _subhanAllahCount = 0;
      _alhamduLillahCount = 0;
      _allahuAkbarCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المسبحة الإلكترونية'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh), // 🔁 أيقونة التحديث
            onPressed: _resetAll,
          ),
        ],
      ),
      body: SingleChildScrollView(        //لجعل جسم الصفحة يمكنه التمرير عموديًا إذا تجاوز ارتفاع الشاشة
        child : Column(
          children: [
            const SizedBox(height: 10),

            // الذكر الاول : سبحان الله
            Center(
              child: Container(
                margin: EdgeInsets.all(5),
                padding: EdgeInsets.only(left:100 , right:100 , top:20 , bottom:20 ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      "سبحان الله",
                      style: TextStyle( fontSize: 30 , color: Colors.teal , fontWeight: FontWeight.bold ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$_subhanAllahCount / $_maxCount',
                      style: TextStyle( fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black87 ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric( vertical: 12, horizontal: 40,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          if (_subhanAllahCount < _maxCount) {
                            _subhanAllahCount++;
                          }
                        });
                      },
                      child: const Text('اضغط للعد', style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),


            // الذكر الثاني : الحمد لله
            Center(
              child: Container(
                margin: EdgeInsets.all(5),
                padding: EdgeInsets.only(left:100 , right:100 , top:20 , bottom:20 ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      "الحمد لله",
                      style: TextStyle( fontSize: 30 , color: Colors.orange , fontWeight: FontWeight.bold ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$_alhamduLillahCount / $_maxCount',
                      style: TextStyle( fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black87 ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric( vertical: 12, horizontal: 40,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          if (_alhamduLillahCount < _maxCount) {
                            _alhamduLillahCount++;
                          }
                        });
                      },
                      child: const Text('اضغط للعد', style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),


            // الذكر الثالث : الله اكبر
            Center(
              child: Container(
                margin: EdgeInsets.all(5),
                padding: EdgeInsets.only(left:100 , right:100 , top:20 , bottom:20 ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      "الله واكبر",
                      style: TextStyle( fontSize: 30 , color: Colors.blue , fontWeight: FontWeight.bold ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$_allahuAkbarCount / $_maxCount',
                      style: TextStyle( fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black87 ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric( vertical: 12, horizontal: 40,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          if (_allahuAkbarCount < _maxCount) {
                            _allahuAkbarCount++;
                          }
                        });
                      },
                      child: const Text('اضغط للعد', style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
