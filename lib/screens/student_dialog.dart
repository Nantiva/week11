import 'package:flutter/material.dart';
import 'package:persist_sqlite/models/student.dart';

Future<Student?> showDialogEdit(BuildContext context, Student student) async {
  final TextEditingController nameCtrl = TextEditingController(text: student.name);
  final TextEditingController ageCtrl = TextEditingController(text: student.age.toString());

  return showDialog<Student>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Edit Student'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(labelText: 'Name : '),
            ),
            TextField(
              controller: ageCtrl,
              decoration: InputDecoration(labelText: 'Age : '),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); //ปิด dialog
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final String name = nameCtrl.text.trim();
              final int? age = int.tryParse(
                ageCtrl.text,
              ); //หากกรอกที่ไม่ใช่ตัวเลข ให้ค่าเป็นค่าว่าง

              if (name.isNotEmpty && age != null) {
                Navigator.pop(context, Student(id: student.id, name : name, age: age));
              }
            },
            child: Text('Save'),
          ),
        ],
      );
    },
  );
} 

Future<Student?> showDialogAdd(BuildContext context) async {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();

  return showDialog<Student>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Add Student'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(labelText: 'Name : '),
            ),
            TextField(
              controller: ageCtrl,
              decoration: InputDecoration(labelText: 'Age : '),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); //ปิด dialog
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final String name = nameCtrl.text.trim();
              final int? age = int.tryParse(
                ageCtrl.text,
              ); //หากกรอกที่ไม่ใช่ตัวเลข ให้ค่าเป็นค่าว่าง

              if (name.isNotEmpty && age != null) {
                Navigator.pop(context, Student(name: name, age: age));
              }
            },
            child: Text('Save'),
          ),
        ],
      );
    },
  );
}
