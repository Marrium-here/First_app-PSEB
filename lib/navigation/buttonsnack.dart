import 'package:material_ui/material_ui.dart';

class ButtonSnack extends StatelessWidget {
  const ButtonSnack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SnackBar Example")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Button Clicked!"),
                duration: Duration(seconds: 10),
                backgroundColor: Colors.blue,
              ),
            );
          },
          child: const Text("Show SnackBar"),
        ),
      ),
    );
  }
}
