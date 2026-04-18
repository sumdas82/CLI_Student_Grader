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

        // will Show students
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

        // existing score checking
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

        // Entering scores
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

        // Add or update scores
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
        print("Option 3 selected for Bonus Points");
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

        // Selection of student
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

        var student = students[selectedIndex];
        if (student["bonus"] != null) {
          print(
            "${student["name"]} already has bonus points (${student["bonus"]})!",
          );
          print("Cannot add new bonus points - bonus already assigned.");
          break;
        }
        // Bonus value 
        print("Enter bonus points (1-10):");
        var bonusInput = stdin.readLineSync()?.trim();
        if (bonusInput == null || bonusInput.isEmpty) {
          print("Invalid bonus input!");
          break;
        }
        var bonusValue = int.tryParse(bonusInput);
        if (bonusValue == null || bonusValue < 1 || bonusValue > 10) {
          print("Bonus must be a number between 1 and 10!");
          break;
        }
        student["bonus"] ??= bonusValue;
        print(
          "Success...Bonus points ($bonusValue) added to student ${student["name"]}.",
        );
        break;
      case "4":
        print("Option 4 selected for adding comments");
        if (students.isEmpty) {
          print("No students available! Please add student first.");
          break;
        }

        // Showing students
        print("\n---Student List ---");
        for (int i = 0; i < students.length; i++) {
          print("${i + 1}. ${students[i]["name"]}");
        }
        print("------------------------\n");

        // Selection of student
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
        print('Enter comments:');
        var comment = stdin.readLineSync();
        students[selectedIndex]["comment"] = comment;
        var displayComment =
            students[selectedIndex]["comment"]?.toUpperCase() ?? "No Comment";
        print("-----------------------------");
        print("Comment saved: $displayComment");
        print("-----------------------------");
        break;
      case "5":
        print("Option 5 selected - View All Students");

        if (students.isEmpty) {
          print("No students available! Please add student first.");
          break;
        }

        print("\n--- All Students ---");

        // Using for-in loop as required
        for (var student in students) {
          
          var tags = [
            student["name"],
            "${student["scores"].length} scores",
            if (student["bonus"] != null) "⭐ Has Bonus",
          ];
          print(tags.join(" • "));
        }

        print("--------------------\n");
        break;
      case "6":
        print("Option 6 selected - View Report Card");

        if (students.isEmpty) {
          print("No students available! Please add student first.");
          break;
        }

        // Showing students
        print("\n---Student List ---");
        for (int i = 0; i < students.length; i++) {
          print("${i + 1}. ${students[i]["name"]}");
        }
        print("------------------------\n");

        // Selection of students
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

        var student = students[selectedIndex];
        print("Selected student: ${student["name"]}\n");

        var scoresList = student["scores"] as List<Map<String, int>>;

        if (scoresList.isEmpty) {
          print("No scores recorded for this student yet!");
          break;
        }

        // Calculate Sum 
        var sum = 0;
        for (var subjectScore in scoresList) {
          sum += subjectScore.values.first;
        }

        var rawAvg = sum / scoresList.length;
        var bonus = student["bonus"] ?? 0;
        var finalAvg = rawAvg + bonus;
        if (finalAvg > 100) finalAvg = 100;

        // Grade assignment using if/else if
        String grade;
        if (finalAvg >= 90) {
          grade = "A";
        } else if (finalAvg >= 80) {
          grade = "B";
        } else if (finalAvg >= 70) {
          grade = "C";
        } else if (finalAvg >= 60) {
          grade = "D";
        } else {
          grade = "F";
        }

        // Comment with null
        var comment =
            student["comment"]?.toUpperCase() ?? "No comment provided";

        // Multi-line string output
        print("""
╔══════════════════════════════╗
║       REPORT CARD            ║
╠══════════════════════════════╝
║  Name:    ${student["name"]}
║  Scores:  ${scoresList.map((s) => s.values.first).toList()}
║  Bonus:   ${bonus != 0 ? "+$bonus" : "None"}
║  Average: ${finalAvg.toStringAsFixed(1)}
║  Grade:   $grade
║  Comment: $comment
╚══════════════════════════════╝
""");

        break;
      case "7":
        print("Option 7 selected - Class Summary");

        if (students.isEmpty) {
          print("No students available! Please add student first.");
          break;
        }

        // Store data
        var classData = <Map<String, dynamic>>[];

        for (var student in students) {
          var scoresList = student["scores"] as List<Map<String, int>>;
          var avg = 0.0;
          var grade = "N/A";

          if (scoresList.isNotEmpty) {
            var sum = 0;
            for (var score in scoresList) sum += score.values.first;
            avg = sum / scoresList.length;
            var bonus = student["bonus"] ?? 0;
            avg = avg + bonus;
            if (avg > 100) avg = 100;

            if (avg >= 90)
              grade = "A";
            else if (avg >= 80)
              grade = "B";
            else if (avg >= 70)
              grade = "C";
            else if (avg >= 60)
              grade = "D";
            else
              grade = "F";
          }

          classData.add({
            "name": student["name"],
            "avg": avg,
            "grade": grade,
            "hasScores": scoresList.isNotEmpty,
          });
        }

        // REQUIREMENT 1
        var summaryLines = [
          for (var data in classData)
            "${data["name"]}: ${data["hasScores"] == true ? (data["avg"] as double).toStringAsFixed(1) : "No scores"}",
        ];

        print("\n--- Class Summary ---");
        for (var line in summaryLines) print(line);
        print("");

        // Display Statistics
        print("Total Students: ${students.length}");

        // Students with scores
        var scoredStudents = [
          for (var data in classData)
            if (data["hasScores"] == true) data["avg"] as double,
        ];

        if (scoredStudents.isEmpty) {
          print("No scores recorded yet!");
          break;
        }

        // Calculate of average, highest, lowest
        var sum = 0.0;
        var highest = scoredStudents[0];
        var lowest = scoredStudents[0];

        for (var avg in scoredStudents) {
          sum += avg;
          if (avg > highest) highest = avg;
          if (avg < lowest) lowest = avg;
        }

        print(
          "Class Average: ${(sum / scoredStudents.length).toStringAsFixed(1)}",
        );
        print("Highest Average: ${highest.toStringAsFixed(1)}");
        print("Lowest Average: ${lowest.toStringAsFixed(1)}");

        // Logic operator &&
        var passCount = 0;
        for (var data in classData) {
          var scoresList =
              students[classData.indexOf(data)]["scores"]
                  as List<Map<String, int>>;
          
          if (scoresList.isNotEmpty && (data["avg"] as double) >= 60) {
            passCount++;
          }
        }

        print("\nPassing Students (has scores AND avg >= 60): $passCount");

        // REQUIREMENT 3
        var uniqueGrades = <String>{};
        for (var data in classData) {
          if (data["hasScores"] == true && data["grade"] != "N/A") {
            uniqueGrades.add(data["grade"] as String);
          }
        }

        print("Unique Grades in Class: ${uniqueGrades.join(", ")}");
        print("");

        break;
        
      case "8":
        running = false;
        break;
      default:
        print("Invalid Choice");
    }
  } while (running);
}
