import 'package:flutter/material.dart';
import '../models/diary.dart';
import '../services/storage.dart';
import 'add_screen.dart';
import 'dart:io';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Diary> list = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    list = await StorageService.get();
    setState(() {});
  }

  void add(Diary d) async {
    list.add(d);
    await StorageService.save(list);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nhật ký")),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, i) {
          final d = list[i];
          return ListTile(
            title: Text(d.title),
            subtitle: Text(d.date),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddScreen()),
          );
          if (result != null) add(result);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}