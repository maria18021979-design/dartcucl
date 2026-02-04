import 'dart:io';
import 'dart:math';
void main() {
  print("Добро пожаловать в калькулятор!");
  print("Здесь вы можете совершит следующие операции:" 
" 1. Арифметические; 2. Сравнение; 3. Логические.");
  print("Выберите операцию: ");

  int menu = int.parse(stdin.readLineSync()!);
  switch(menu) {
    case 1:
  print("Доступные операции: +  -  *  /  ~/  %  pow");
  print("Введите символ операции: ");
  String ar_op = stdin.readLineSync()!;

  if (ar_op == 'pow') {
    print("Введите первое число: ");
    int a = int.parse(stdin.readLineSync()!);
    print("Введите второе число: ");
    int b = int.parse(stdin.readLineSync()!);
    print(pow(a, b));
    break;
  }

  if (ar_op == "~/" || ar_op == "%") {
    print("Введите первое число: ");
    int a = int.parse(stdin.readLineSync()!);
    print("Введите второе число: ");
    int b = int.parse(stdin.readLineSync()!);

    if (b == 0) {
      print("деление на 0");
    } else {
      if (ar_op == "~/") print(a ~/ b);
      if (ar_op == "%") print(a % b);
    }

    break;
  }

  print("Введите первое число: ");
  double a1 = double.parse(stdin.readLineSync()!);
  print("Введите второе число: ");
  double b1 = double.parse(stdin.readLineSync()!);

  if (ar_op == "+") print(a1 + b1);
  if (ar_op == "-") print(a1 - b1);
  if (ar_op == "*") print(a1 * b1);

  if (ar_op == "/") {
    if (b1 == 0) {
      print("деление на 0");
    } else {
      print(a1 / b1);
    }
  }

  break;

  case 2:
    print("Доступные операции: ==  !=  >  <  >=  <=");
      print("Введи оператор: ");
      String sr_op = stdin.readLineSync()!;

      print("Введите первое число:");
      double a = double.parse(stdin.readLineSync()!);
      print("Введите второе число:");
      double b = double.parse(stdin.readLineSync()!);

      if (sr_op == "==") {
        print(a == b);
      }
      if (sr_op == "!=") {
        print(a != b);
      }
      if (sr_op == ">") {
        print(a > b);
      }
      if (sr_op == "<") {
        print(a < b);
      }
      if (sr_op == ">=") {
        print(a >= b);
      }
      if (sr_op == "<=") {
        print(a <= b); 
      } 
      break;
    case 3:
      print("Доступные операции: &&  ||  !");
      print("Введите оператор:");
      String l_op = stdin.readLineSync()!;

      if (l_op == "!") {
        print("Введите число (0 или 1):");
        int ai = int.parse(stdin.readLineSync()!);
        bool a = (ai == 1);
        print(!a);
        break;
      }

      print("Введите первое число (0 или 1):");
      int ai = int.parse(stdin.readLineSync()!);
      bool a = (ai == 1);

      print("Введите второе число (0 или 1):");
      int bi = int.parse(stdin.readLineSync()!);
      bool b = (bi == 1);

      if (l_op == "&&") {
        print(a && b);
      }
      if (l_op == "||") {
        print(a || b);
      }
      break;

    default:
      print("Нет такого пункта");

}


}
