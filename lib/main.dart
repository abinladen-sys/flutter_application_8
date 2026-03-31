import 'dart:io';

void main() {
  print("write your birth: yyyy/mm/dd");
  String birth = stdin.readLineSync()!;
  List<String> calculate_age = birth.split("/");
  int year = 0;
  int month = 0;
  int day = 0;
  for (var i = 0; i < calculate_age.length; i++) {
    year = int.parse(calculate_age[0]);
    month = int.parse(calculate_age[1]);
    day = int.parse(calculate_age[2]);
  }

  DateTime date = DateTime(year, month, day);
  DateTime today = DateTime.now();
  int age = today.year - date.year;

  if (age >= 18) {
    print("You can vote because your age is $age");
  } else {
    print("You can't vote because your age is $age");
  }
}
