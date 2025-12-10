import '../models/user_model.dart';
import 'storage_service.dart';
import '../utils/hash_util.dart';

class AuthService {
  final StorageService storageService = StorageService();

  // تسجيل مستخدم جديد
  Future<bool> register(User user) async {
    List<User> users = await storageService.readUsers();

    if (users.any((u) => u.username == user.username)) {
      return false; // اسم المستخدم موجود
    }

    users.add(user);
    await storageService.saveUsers(users);
    return true;
  }

  // تسجيل الدخول
  Future<User?> login(String username, String password) async {
    List<User> users = await storageService.readUsers();

    // البحث عن المستخدم باسم المستخدم
    final user = users.where((u) => u.username == username).toList();

    if (user.isEmpty) {
      return null; // المستخدم غير موجود
    }

    final hashedPassword = hashPassword(password);
    if (user.first.passwordHash == hashedPassword) {
      return user.first; // تسجيل الدخول ناجح
    }

    return null; // كلمة المرور خاطئة
  }
}
