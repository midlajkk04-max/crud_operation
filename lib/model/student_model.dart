import 'package:hive/hive.dart';

part 'student_model.g.dart';

@HiveType(typeId: 0)
class StudentModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String age;

  @HiveField(2)
  String studentClass;

  @HiveField(3)
  String address;

  @HiveField(4)
  String imagePath; // 🔥 gallery image path

  StudentModel({
    required this.name,
    required this.age,
    required this.studentClass,
    required this.address,
    required this.imagePath,
  });
}
