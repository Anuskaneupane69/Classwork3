import 'package:material_ui/material_ui.dart';
import '../widgets/textfield_widget.dart';
import '../widgets/button_widget.dart';

class SimpleIntrestPage extends StatefulWidget {
  const SimpleIntrestPage({super.key});

  @override
  State<SimpleIntrestPage> createState() => _SimpleIntrestPageState();
}

class _SimpleIntrestPageState extends State<SimpleIntrestPage> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  final TextEditingController thirdController = TextEditingController();

  double result = 0;

  final _gap = SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Interest"),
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
                labelText: "Enter a Principal:",
                errorText: "Please Enter Principal.",
                keyboardType: TextInputType.number,
              ),

              _gap,

              TextFieldWidget(
                controller: secondController,
                labelText: "Enter a Time:",
                errorText: "Please Enter Time.",
                keyboardType: TextInputType.number,
              ),

              _gap,

              TextFieldWidget(
                controller: thirdController,
                labelText: "Enter a Rate:",
                errorText: "Please Enter Rate.",
                keyboardType: TextInputType.number,
              ),

              _gap,

              ButtonWidget(
                text: "Calculate SI",
                onPressed: () {
                  if (_globalKey.currentState!.validate()) {
                    final first = double.parse(firstController.text.trim());
                    final second = double.parse(secondController.text.trim());
                    final third = double.parse(thirdController.text.trim());

                    setState(() {
                      result = (first * second * third) / 100;
                    });
                  }
                },
              ),

              Text(
                "Result : $result",
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}