import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class ExampleRiveWidget extends StatefulWidget {
  const ExampleRiveWidget({super.key});

  @override
  State<ExampleRiveWidget> createState() => _ExampleRiveWidgetState();
}

class _ExampleRiveWidgetState extends State<ExampleRiveWidget> {
  late File file;
  late File fileNoCrop;
  late RiveWidgetController controller;
  late RiveWidgetController controllerNoCrop;
  late ViewModelInstance viewModelInstance;
  late ViewModelInstance viewModelInstanceNoCrop;
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    initRive();
  }

  void initRive() async {
    file = (await File.asset(
      'assets/clipped_button.riv',
      riveFactory: Factory.rive,
    ))!;
    controller = RiveWidgetController(file);
    viewModelInstance = controller.dataBind(DataBind.auto());
    fileNoCrop = (await File.asset(
      'assets/clipped_button.riv',
      // Choose which renderer to use
      riveFactory: Factory.flutter,
    ))!;
    controllerNoCrop = RiveWidgetController(fileNoCrop);
    viewModelInstanceNoCrop = controllerNoCrop.dataBind(DataBind.auto());
    setState(() => isInitialized = true);
  }

  @override
  void dispose() {
    // This widget state created the file, controller, and view model instance.
    // Dispose them once they are no longer needed.
    file.dispose();
    controller.dispose();
    viewModelInstance.dispose();
    fileNoCrop.dispose();
    controllerNoCrop.dispose();
    viewModelInstanceNoCrop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return Container(
        color: Colors.grey[300],
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 8,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Factory: Factory.rive',
              style: TextStyle(color: Colors.black),
            ),
            SizedBox(
              height: 48,
              child: RiveWidget(
                controller: controller,
                fit: Fit.layout,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Factory: Factory.flutter',
              style: TextStyle(color: Colors.black),
            ),
            SizedBox(
              height: 48,
              child: RiveWidget(
                controller: controllerNoCrop,
                fit: Fit.layout,
              ),
            )
          ],
        ));
  }
}
