import 'dart:io';

const String appTitle = '===== Student Grader v1.0 =====';
final Subjects = {'Math', 'Science', 'English', 'History'};
var students = [];
var running = true;

void main() {
  do {
    print("""
$appTitle
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. Add Student
2. Record Mark
3. Add Bonus Points
4. Add Comment
5. View All Students
6. View Report Card
7. Class Summary
8. Exit

Choose an option:
""");

    var choice = stdin.readLineSync()?.trim();
    switch (choice) {
      case "1":
        //Option # 01
        print("Enter Student name:");
        var name = stdin.readLineSync();
        var newStudent = {
          "name": name,
          "scores": <Map<String, int>>[],
          "subject": {...Subjects},
          "bonus": null,
          "comment": null,
        };
        students.add(newStudent);
        print("Added $name");
        break;
      case "2":
        print("Option 2 selected for recording score");
        if (students.isEmpty) {
          print("No students available! Please add student first.");
          break;
        }

        // Show students
        print("\n---Student List ---");
        for (int i = 0; i < students.length; i++) {
          print("${i + 1}. ${students[i]["name"]}");
        }
        print("------------------------\n");

        // Select student
        print("Select student number: (1-${students.length}):");
        var input = stdin.readLineSync()?.trim();
        if (input == null || input.isEmpty) {
          print("Invalid Input");
          break;
        }
        var selectedIndex = int.tryParse(input);
        if (selectedIndex == null) {
          print("Please enter a valid number!");
          break;
        }
        selectedIndex = selectedIndex - 1;

        if (selectedIndex < 0 || selectedIndex >= students.length) {
          print("Invalid student selection!");
          break;
        }
        print("Selected student: ${students[selectedIndex]["name"]}");

        // Select subject
        print("\nWhich Subject? (${Subjects.join(', ')})");
        print("Enter subject name: "); // ← ADD THIS PROMPT
        var subject = stdin.readLineSync()?.trim();

        if (subject == null || subject.isEmpty) {
          print("Invalid Subject! Please enter a subject name.");
          break;
        }

        if (!Subjects.contains(subject)) {
          print(
            "Choose the correct subject! Available subjects: ${Subjects.join(', ')}",
          );
          break;
        }

        print("You selected: $subject");

        // Check for existing score
        var scores =
            students[selectedIndex]["scores"] as List<Map<String, int>>;
        var existingScoreIndex = scores.indexWhere(
          (score) => score.containsKey(subject),
        );

        if (existingScoreIndex != -1) {
          print(
            "A score for $subject already exists (${scores[existingScoreIndex][subject]}). Do you want to overwrite? (y/n):",
          );
          var overwrite = stdin.readLineSync()?.toLowerCase();
          if (overwrite != 'y') {
            print("Score not updated.");
            break;
          }
        }

        // Enter score
        var score = -1;
        while (score < 0 || score > 100) {
          print("Enter score (0-100):");
          var scoreInput = stdin.readLineSync()?.trim();
          var parsed = int.tryParse(scoreInput ?? '');

          if (parsed == null) {
            print("Invalid: Enter a number between 0-100.");
            continue;
          }

          if (parsed < 0 || parsed > 100) {
            print("Score must be between 0 and 100.");
            continue;
          }

          score = parsed;
        }

        // Add or update score
        if (existingScoreIndex != -1) {
          scores[existingScoreIndex][subject] = score;
          print(
            "✓ Score updated successfully for ${students[selectedIndex]["name"]} in $subject: $score",
          );
        } else {
          scores.add({subject: score});
          print(
            "✓ Score added for ${students[selectedIndex]["name"]} in $subject: $score",
          );
        }
        break;
      case "3":
        break;
      case "4":
        break;
      case "5":
        break;
      case "6":
        break;
      case "7":
        break;
      case "8":
        running = false;
        break;
      default:
        print("Invalid Choice");
    }
  } while (running);
}
