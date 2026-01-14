import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_taskk/model/student_model.dart';
import 'package:hive_taskk/view/add_edit.dart';



class DetailPage extends StatelessWidget {
  final StudentModel student;
  const DetailPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditPage(student: student),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await student.delete();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 60,
            backgroundImage:
                FileImage(File(student.imagePath)),
          ),
          const SizedBox(height: 20),
          Text(student.name),
          Text(student.age),
          Text(student.studentClass),
          Text(student.address),
        ],
      ),
    );
  }
}
