import 'package:flutter_firstapp/pages/area_circle_page.dart';
import 'package:flutter_firstapp/pages/arithmetic_page.dart';
import 'package:flutter_firstapp/pages/simple_intrest_page.dart';
import 'package:flutter_firstapp/pages/studentdetailpages.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> _bottomScreens = const [
    const AreaCirclePage(),
    const ArithmeticPage(),
    const SimpleIntrestPage(),
    const StudentDetailPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: true,
      ),
      body: _bottomScreens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const[
          BottomNavigationBarItem(icon: Icon(Icons.circle),
          label: "area of cricle"
          ),
          BottomNavigationBarItem(icon: Icon(Icons.calculate),
          label: "arithemetic"
          ),
          BottomNavigationBarItem(icon: Icon(Icons.percent),
          label: "SI"
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person),
          label: "Student detail"
          )
          
        ],
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        ),
    );
  }
}
