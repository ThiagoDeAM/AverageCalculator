class StudentAverage {
  final String name;
  final String email;
  final double grade1;
  final double grade2;
  final double grade3;
  final double average;

  const StudentAverage({
    required this.name,
    required this.email,
    required this.grade1,
    required this.grade2,
    required this.grade3,
    required this.average,
  });

  StudentAverage copyWith({
    String? name,
    String? email,
    double? grade1,
    double? grade2,
    double? grade3,
    double? average,
  }) {
    return StudentAverage(
      name: name ?? this.name,
      email: email ?? this.email,
      grade1: grade1 ?? this.grade1,
      grade2: grade2 ?? this.grade2,
      grade3: grade3 ?? this.grade3,
      average: average ?? this.average,
    );
  }
}
