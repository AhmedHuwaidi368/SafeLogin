import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class DebugPage extends StatefulWidget {
  const DebugPage({super.key});

  @override
  State<DebugPage> createState() => _DebugPageState();
}

class _DebugPageState extends State<DebugPage> {
  String filePath = "لم يتم جلب المسار بعد";
  String fileContent = "لا يوجد بيانات بعد";

  /// الحصول على مسار الملف
  Future<void> getFilePath() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/users.json");
    setState(() {
      filePath = file.path;
    });
  }

  /// قراءة محتوى الملف
  Future<void> readFile() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/users.json");

      if (await file.exists()) {
        final content = await file.readAsString();
        setState(() {
          fileContent = content;
        });
      } else {
        setState(() {
          fileContent = "ملف users.json غير موجود";
        });
      }
    } catch (e) {
      setState(() {
        fileContent = "حدث خطأ أثناء قراءة الملف: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Debug Viewer")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton(
                onPressed: getFilePath,
                child: const Text("عرض مسار الملف"),
              ),
              const SizedBox(height: 10),
              const Text(
                "المسار:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(filePath),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: readFile,
                child: const Text("قراءة بيانات المستخدمين"),
              ),
              const SizedBox(height: 10),
              const Text(
                "محتوى الملف:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(fileContent),
            ],
          ),
        ),
      ),
    );
  }
}
