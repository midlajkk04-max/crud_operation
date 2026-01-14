import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_taskk/model/student_model.dart';
import 'package:image_picker/image_picker.dart';

class AddEditPage extends StatefulWidget {
  final StudentModel? student;
  const AddEditPage({super.key, this.student});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final name = TextEditingController();
  final age = TextEditingController();
  final cls = TextEditingController();
  final address = TextEditingController();

  File? image;

  @override
  void initState() {
    super.initState();
    if (widget.student != null) {
      name.text = widget.student!.name;
      age.text = widget.student!.age;
      cls.text = widget.student!.studentClass;
      address.text = widget.student!.address;
    }
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add / Edit Student')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage: image != null
                    ? FileImage(image!)
                    : (widget.student != null &&
                            widget.student!.imagePath.isNotEmpty)
                        ? FileImage(File(widget.student!.imagePath))
                        : null,
                child: (image == null &&
                        (widget.student == null ||
                            widget.student!.imagePath.isEmpty))
                    ? const Icon(Icons.camera_alt, size: 40)
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: age,
              decoration: const InputDecoration(labelText: 'Age'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: cls,
              decoration: const InputDecoration(labelText: 'Class'),
            ),
            TextField(
              controller: address,
              decoration: const InputDecoration(labelText: 'Address'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // Make sure user picks image for new student
                if (widget.student == null && image == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select an image')),
                  );
                  return;
                }

                final box = Hive.box<StudentModel>('students');

                if (widget.student == null) {
                  // Adding new student
                  final newStudent = StudentModel(
                    name: name.text,
                    age: age.text,
                    studentClass: cls.text,
                    address: address.text,
                    imagePath: image!.path,
                  );
                  await box.add(newStudent);
                } else {
                  // Editing existing student
                  widget.student!
                    ..name = name.text
                    ..age = age.text
                    ..studentClass = cls.text
                    ..address = address.text;

                  if (image != null) {
                    widget.student!.imagePath = image!.path;
                  }
                  await widget.student!.save();
                }

                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
