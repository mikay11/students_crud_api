class Student {
  final int id;
  final String name;
  final String course;
  final int year;
  bool isSynced;

  Student({
    required this.id,
    required this.name,
    required this.course,
    required this.year,
    this.isSynced = true,
  });

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: int.parse(json['id'].toString()),
        name: json['name'] ?? '',
        course: json['course'] ?? '',
        year: int.parse((json['year'] ?? '1').toString()),
        isSynced: json['is_synced'] == 1 || json['is_synced'] == null,
      );

  factory Student.fromLocalDb(Map<String, dynamic> json) => Student(
        id: json['id'] ?? 0,
        name: json['name'] ?? '',
        course: json['course'] ?? '',
        year: json['year'] ?? 1,
        isSynced: json['is_synced'] == 1,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'course': course,
        'year': year,
      };

  Map<String, dynamic> toDbMap() => {
        'id': id,
        'name': name,
        'course': course,
        'year': year,
        'is_synced': isSynced ? 1 : 0,
      };
}