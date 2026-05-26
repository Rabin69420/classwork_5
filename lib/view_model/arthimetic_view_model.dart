import 'package:flutter_riverpod/flutter_riverpod.dart';

final arithmeticViewModelProvider = NotifierProvider<ArithmeticViewModel, double>(() {
  return ArithmeticViewModel();
});

class ArithmeticViewModel extends Notifier<double> {
  @override
  double build() {
    return 0.0;
  }

  void add(String val1, String val2) {
    state = (double.tryParse(val1) ?? 0) + (double.tryParse(val2) ?? 0);
  }

  void subtract(String val1, String val2) {
    state = (double.tryParse(val1) ?? 0) - (double.tryParse(val2) ?? 0);
  }

  void multiply(String val1, String val2) {
    state = (double.tryParse(val1) ?? 0) * (double.tryParse(val2) ?? 0);
  }

  void divide(String val1, String val2) {
    double n1 = double.tryParse(val1) ?? 0;
    double n2 = double.tryParse(val2) ?? 0;
    state = n2 != 0 ? n1 / n2 : 0.0;
  }
}