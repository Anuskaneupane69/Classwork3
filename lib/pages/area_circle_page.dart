import 'package:material_ui/material_ui.dart';
import '../widgets/textfield_widget.dart';
import '../widgets/button_widget.dart';

class AreaCirclePage extends StatefulWidget {
  const AreaCirclePage({super.key});

  @override
  State<AreaCirclePage> createState() => _AreaCirclePageState();
}

class _AreaCirclePageState extends State<AreaCirclePage> {
  final TextEditingController firstController = TextEditingController();

  double result = 0;

  final _gap = SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Area of Circle"),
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
                labelText: "Enter a radius of Circle:",
                errorText: "Please Enter radius of Circle.",
                keyboardType: TextInputType.number,
              ),

              _gap,

              ButtonWidget(
                text: "Calculate Area",
                onPressed: () {
                  if (_globalKey.currentState!.validate()) {
                    final first =
                        double.parse(firstController.text.trim());

                    setState(() {
                      result = 3.14 * first * first;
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