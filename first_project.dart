import "dart:io";

void main() {
  var input = stdin.readLineSync();
  var input1 = stdin.readLineSync();
  var input3 = stdin.readLineSync();

  List<String> num1 = input!.split(' ');
  List<int> numbers = num1.map(int.parse).toList();

  List<String> num2 = input1!.split(' ');
  List<int> numbers2 = num2.map(int.parse).toList();

  int n = int.parse(input3!);

  var myMap = Map<int, int>.fromIterables(numbers, numbers2);

  myMap.removeWhere((key, value) => key % n == 0);

  print(myMap.values.reduce((a, b) => a + b));
}
