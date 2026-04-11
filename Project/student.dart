import 'dart:io';

void main() {
  var students = [];
  int choice;

  do {
    print("""
===== Student Grader v1.0 =====

1. Add Student
2. Record Score
3. Add Bonus Points
4. Add Comment
5. View All Students
6. View Report Card
7. Class Summary
8. Exit

Choose an option:
""");

    choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        print("Option 1 selected");
        break;

      case 2:
        print("Option 2 selected");
        break;

      case 8:
        print("Exiting...");
        break;

      default:
        print("Invalid option");
    }

  } while (choice != 8);
}