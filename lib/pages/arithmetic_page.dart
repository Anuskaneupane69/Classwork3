import 'package:material_ui/material_ui.dart';
import '../widgets/textfield_widget.dart';
import '../widgets/button_widget.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  // Controllers
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  // Variables
  double result = 0;

  final _gap = SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithmetic Operations"),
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
                labelText: "Enter a First Number:",
                errorText: "Please Enter First Number.",
                keyboardType: TextInputType.number,
              ),

              _gap,

              TextFieldWidget(
                controller: secondController,
                labelText: "Enter a Second Number:",
                errorText: "Please Enter Second Number.",
                keyboardType: TextInputType.number,
              ),

              _gap,

              ButtonWidget(
                text: "Add",
                onPressed: () {
                  if (_globalKey.currentState!.validate()) {
                    final first = double.parse(firstController.text.trim());
                    final second = double.parse(secondController.text.trim());

                    setState(() {
                      result = first + second;
                    });
                  }
                },
              ),

              ButtonWidget(
                text: "Sub",
                onPressed: () {
                  if (_globalKey.currentState!.validate()) {
                    final first = double.parse(firstController.text.trim());
                    final second = double.parse(secondController.text.trim());

                    setState(() {
                      result = first - second;
                    });
                  }
                },
              ),

              ButtonWidget(
                text: "Mul",
                onPressed: () {
                  if (_globalKey.currentState!.validate()) {
                    final first = double.parse(firstController.text.trim());
                    final second = double.parse(secondController.text.trim());

                    setState(() {
                      result = first * second;
                    });
                  }
                },
              ),

              ButtonWidget(
                text: "Div",
                onPressed: () {
                  if (_globalKey.currentState!.validate()) {
                    final first = double.parse(firstController.text.trim());
                    final second = double.parse(secondController.text.trim());

                    setState(() {
                      result = first / second;
                    });
                  }
                },
              ),

              Text(
                "Result : $result",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}