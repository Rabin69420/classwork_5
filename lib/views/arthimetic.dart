import 'package:classwork_5/view_model/arthimetic_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appBarProvider = Provider<String>((ref) => "Arithmetic");

class ArithmeticScreen extends ConsumerWidget {
  ArithmeticScreen({super.key});

  final firstController = TextEditingController();
  final secondController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(arithmeticViewModelProvider);
    final vm = ref.read(arithmeticViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(ref.read(appBarProvider))),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextFormField(
              controller: firstController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'First Number'),
            ),
            TextFormField(
              controller: secondController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Second Number'),
            ),
            const SizedBox(height: 20),
            Text('Result: $result', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 3,
              children: [
                ElevatedButton(
                  onPressed: () => vm.add(firstController.text, secondController.text),
                  child: const Text('Add'),
                ),
                ElevatedButton(
                  onPressed: () => vm.subtract(firstController.text, secondController.text),
                  child: const Text('Subtract'),
                ),
                ElevatedButton(
                  onPressed: () => vm.multiply(firstController.text, secondController.text),
                  child: const Text('Multiply'),
                ),
                ElevatedButton(
                  onPressed: () => vm.divide(firstController.text, secondController.text),
                  child: const Text('Divide'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}