// Module 2 Assignment
// Student Info System
// Batch 17: Sumon kanti Das

void main() {
  print("Step # 02, Practicing Lists (Ordered Data)");

  // Growable List
  List<String> studentData = ["Sharif", "Jaber"];
  studentData.add("Taher");
  studentData.insert(1, "Kalam");
  studentData.remove("Jaber");

  

  // Sorting list
  List<int> numbers = [5, 2, 9, 1];
  numbers.sort();

  print("Sorted Numbers: $numbers");
  
  // Fixed-length List
  List<int> fixedList = List.filled(3, 0);
  fixedList[0] = 10;
  fixedList[1] = 20;
  fixedList[2] = 30;

  print("Fixed List: $fixedList");

  
  print("Step # 03, Practicing Sets (Unique Elements)");

  Set<int> setA = {1, 2, 3, 3};
  print("Set A: $setA");

  setA.add(4);
  setA.remove(2);

  print("Updated Set A: $setA");

  Set<int> setB = {3, 4, 5};

  print("Union: ${setA.union(setB)}");
  print("Intersection: ${setA.intersection(setB)}");
  print("Difference (A - B): ${setA.difference(setB)}");


  print("Step # 04, Practicing Maps (Key-Value Pairs)");

  Map<String, String> student = {
    "name": "Rahim",
    "grade": "A",
  };

  print("Student Name: ${student["name"]}");
  print("Student Grade: ${student["grade"]}");

  // NESTED MAP
  print("Step # 05, Working with Nested Maps");

  Map<int, Map<String, String>> students = {
    1: {"name": "Rahim", "grade": "A"},
    2: {"name": "Karim", "grade": "B"},
  };

  print("Student Roll 1 Name: ${students[1]!["name"]}");
  print("Student Roll 2 Grade: ${students[2]!["grade"]}");

  print ("Step # 06, Using Map methods and collection operators");

  print("Keys: ${student.keys}");
  print("Values: ${student.values}");

  // STUDENT INFO SYSTEM

  print("Step # 07 & 08, Planning the Student Info System mini project");

    List<Map<String, dynamic>> studentList = [
    {"name": "Rahim", "roll": 1, "grade": "A"},
    {"name": "Karim", "roll": 2, "grade": "B"},
  ];

  //ADD NEW STUDENT

  studentList.add({
    "name": "Salam",
    "roll": 3,
    "grade": "A+"
  });


  // DISPLAY ALL STUDENTS

  print("\n--- Student List ---");

  for (var student in studentList) {
    print(
      "Name: ${student["name"]}, Roll: ${student["roll"]}, Grade: ${student["grade"]}"
    );
  }

  // REMOVE STUDENT

  studentList.removeWhere((student) => student["roll"] == 2);

  print("\n--- After Removing Roll 2 ---");

  for (var student in studentList) {
    print(
      "Name: ${student["name"]}, Roll: ${student["roll"]}, Grade: ${student["grade"]}"
    );
  }

  print("Growable List: $studentData");

  print("Tested Successfully");
}