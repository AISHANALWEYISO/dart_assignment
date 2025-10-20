
// Create same program without using a list.
// Ensure that the  attributes of the class are required i.e do not use null safety.


class Student {
  String name;
  int mark1;
  int mark2;
  int mark3;

  // Constructor with required attributes (no null safety)
  Student(this.name, this.mark1, this.mark2, this.mark3);

  // Function to calculate average
  double getAverage() {
    return (mark1 + mark2 + mark3) / 3;
  }

  void displayInfo() {
    print("Student Name: $name");
    print("Average Mark: ${getAverage()}");
  }
}

void main() {
  print("Output");
  Student s1 = Student("Aisha", 80, 70, 90);
  s1.displayInfo();

  // Make use of the same program, ensure the class attributes are nullable
  // with a default value to ensure there is no null pointer exception.


  print("\n=== Question 2 Output ===");
  Student2 s2 = Student2(name: "Aisha", mark1: null, mark2: 75, mark3: null);
  s2.displayInfo();

 
  // Utilize the same program to have a list to store the marks.
  // The class properties must be required.
  // The Average mark function must use a basic/beginner approach
  // to calculate the average mark (no inbuilt sum or average functions).
  // Ensure all approaches utilize a constructor to initialize the class attributes.


  print("\n=== Question 3 Output ===");
  Student3 s3 = Student3("Aisha", [80, 70, 90, 100]);
  s3.displayInfo();
}


class Student2 {
  String? name;
  int? mark1;
  int? mark2;
  int? mark3;

  // Constructor with default values
  Student2({this.name = "Unknown", this.mark1 = 0, this.mark2 = 0, this.mark3 = 0});

  double getAverage() {
    return ((mark1 ?? 0) + (mark2 ?? 0) + (mark3 ?? 0)) / 3;
  }

  void displayInfo() {
    print("Student Name: $name");
    print("Average Mark: ${getAverage()}");
  }
}


class Student3 {
  String name;
  List<int> marks;

  Student3(this.name, this.marks);

  double getAverage() {
    int total = 0;
    int count = 0;

    // Basic loop to sum the marks manually
    for (int mark in marks) {
      total += mark;
      count++;
    }

    return total / count;
  }

  void displayInfo() {
    print("Student Name: $name");
    print("Marks: $marks");
    print("Average Mark: ${getAverage()}");
  }
}
