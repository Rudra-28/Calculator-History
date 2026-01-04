import 'package:apps/history.dart';
import 'package:flutter/material.dart';

class MathProvider extends ChangeNotifier {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();

  List<HistoryModel>historyList = [];

  double result = 0;
  void dispose() {
    num1.dispose();
    num2.dispose();
    super.dispose();
  }

  void add() {
    final double n1 = double.tryParse(num1.text) ?? 0;
    final double n2 = double.tryParse(num2.text) ?? 0;
    result = (n1 + n2);
    historyList.add(
      HistoryModel(num1: n1, num2: n2, result: result, operator: "+"),
    );
  num1.clear();
  num2.clear();
    notifyListeners();
  }

  void sub() {
    final double n1 = double.tryParse(num1.text) ?? 0;
    final double n2 = double.tryParse(num2.text) ?? 0;
    result = n1 - n2;
    historyList.add(HistoryModel(num1: n1, num2: n2, result: result, operator: "-"));
    notifyListeners();
  }

  void div() {
   final double n1 = double.tryParse(num1.text) ?? 0;
    final double n2 = double.tryParse(num2.text) ?? 0;
     historyList.add(HistoryModel(num1: n1, num2: n2, result: result, operator: "/"));
    notifyListeners();
  }

  void mul() {
    final double n1 = double.tryParse(num1.text) ?? 0;
    final double n2 = double.tryParse(num2.text) ?? 0;
    result = n1 * n2;
  historyList.add(HistoryModel(num1: n1, num2: n2, result: result, operator: "*"));
    notifyListeners();
  }
}
