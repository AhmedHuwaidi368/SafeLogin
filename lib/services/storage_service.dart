import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/user_model.dart';

class StorageService {
  Future<File> _localFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/users.json');
  }

  // قراءة المستخدمين
  Future<List<User>> readUsers() async {
    try {
      final file = await _localFile();
      if (await file.exists()) {
        final contents = await file.readAsString();
        if (contents.isEmpty) return [];
        return User.listFromJson(contents);
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  // حفظ المستخدمين
  Future<void> saveUsers(List<User> users) async {
    final file = await _localFile();
    final jsonString = User.listToJson(users);
    await file.writeAsString(jsonString, flush: true);
  }
}
