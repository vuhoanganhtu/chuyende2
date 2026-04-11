import 'package:flutter/material.dart';
import '../models/diary.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:intl/intl.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();

  File? image;
  DateTime? selectedDate;
  bool reminder = false;

  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  Future pickDateTime() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (date == null) return;

    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    setState(() {
      selectedDate = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void save() {
    final diary = Diary(
      title: title.text,
      content: content.text,
      date: DateFormat('dd/MM/yyyy HH:mm')
          .format(selectedDate ?? DateTime.now()),
      imagePath: image?.path,
      reminder: reminder,
    );

    Navigator.pop(context, diary);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thêm nhật ký")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: "Tiêu đề"),
            ),
            TextField(
              controller: content,
              decoration: const InputDecoration(labelText: "Nội dung"),
            ),
            ElevatedButton(
              onPressed: pickDateTime,
              child: const Text("Chọn thời gian"),
            ),
            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Chọn ảnh"),
            ),
            SwitchListTile(
              title: const Text("Nhắc lại"),
              value: reminder,
              onChanged: (v) {
                setState(() {
                  reminder = v;
                });
              },
            ),
            ElevatedButton(
              onPressed: save,
              child: const Text("Lưu"),
            )
          ],
        ),
      ),
    );
  }
}