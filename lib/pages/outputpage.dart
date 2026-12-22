import 'package:material_ui/material_ui.dart';

class OutputPage extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String gender;
  final String department;

  const OutputPage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.department,
  });

  // Function to show AlertDialog
  void _showAlertDialog(BuildContext context) {

    AlertDialog alert = AlertDialog(
      title: Text("Delete?"),

      content: Text(
        "Are you sure you want to delete $firstName $lastName?",
      ),

      actions: [

        TextButton(
          child: Text("No"),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        TextButton(
          child: Text("Yes"),
          onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
        ),

      ],
    );

    // Show AlertDialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Details"),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(8),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              "First Name: $firstName",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 10),

            Text(
              "Last Name: $lastName",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 10),

            Text(
              "Gender: $gender",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 10),

            Text(
              "Department: $department",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 20),

            // Delete Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _showAlertDialog(context);
                },
                child: Text("Delete"),
              ),
            ),

            SizedBox(height: 10),

            // Back Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Back"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
