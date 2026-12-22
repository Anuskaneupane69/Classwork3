import 'package:flutter/widgets.dart';
import 'package:flutter_firstapp/pages/area_circle_page.dart';
import 'package:flutter_firstapp/pages/arithmetic_page.dart';
import 'package:flutter_firstapp/pages/simple_intrest_page.dart';
import 'package:flutter_firstapp/pages/studentdetailpages.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => Dashboard();
}

class Dashboard extends State<DashboardPage> {
  int _selectdIndex= 0;
  List<Widget>LstBottomScreen=[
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
      body: LstBottomScreen[_selectdIndex],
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
        currentIndex: _selectdIndex,
        onTap: (index){
          setState(() {
            _selectdIndex=index;
          });
        },
        ),
    );
  }
}