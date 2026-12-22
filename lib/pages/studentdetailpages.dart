
import 'package:flutter_firstapp/pages/outputpage.dart';
import 'package:flutter_firstapp/widgets/button_widget.dart';
import 'package:flutter_firstapp/widgets/textfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailPage extends StatefulWidget {
  const StudentDetailPage({super.key});

  @override
  State<StudentDetailPage> createState() => _StudentDetailPageState();
}

class _StudentDetailPageState extends State<StudentDetailPage> {
  // Controllers
  final TextEditingController firstController = TextEditingController();
  final TextEditingController lastController = TextEditingController();

  // Variables
  String? gender;
  String? department;

  final _globalKey = GlobalKey<FormState>();
  final _gap = SizedBox(height: 10);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Details"),
        centerTitle: true,
      ),
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              TextFieldWidget(
                controller: firstController,
                labelText: "First Name",
                errorText: "Please Enter First Name",
              ),

              _gap,

              TextFieldWidget(
                controller: lastController,
                labelText: "Last Name",
                errorText: "Please Enter Last Name",
              ),

              _gap,

              Text("Gender"),

              RadioGroup<String>(
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value;
                  });
                },
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: Text("Male"),
                      value: "Male",
                    ),
                    RadioListTile<String>(
                      title: Text("Female"),
                      value: "Female",
                    ),
                    RadioListTile<String>(
                      title: Text("Other"),
                      value: "Other",
                    ),
                  ],
                ),
              ),

              _gap,

              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Department",
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: "Sales",
                    child: Text("Sales"),
                  ),
                  DropdownMenuItem(
                    value: "Finance",
                    child: Text("Finance"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    department = value;
                  });
                },
              ),

              _gap,

              ButtonWidget(
                text: "Show Details",
                onPressed: () {
                  if (_globalKey.currentState!.validate() &&
                      gender != null &&
                      department != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OutputPage(
                          firstName: firstController.text,
                          lastName: lastController.text,
                          gender: gender!,
                          department: department!,
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}