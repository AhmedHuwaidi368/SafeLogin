import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../utils/hash_util.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final AuthService authService = AuthService();

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  String name = '';
  String username = '';
  String email = '';
  String gender = 'ذكر';
  DateTime? birthDate;
  String password = '';

  final List<String> genders = ['ذكر', 'أنثى'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء حساب جديد'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // الاسم
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'الاسم الكامل',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'الاسم مطلوب';
                  if (value.length < 3) return 'يجب أن لا يقل الاسم عن 3 أحرف';
                  return null;
                },
                onSaved: (value) => name = value!,
              ),
              const SizedBox(height: 12),

              // تاريخ الميلاد
              TextFormField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: birthDate == null
                      ? 'تاريخ الميلاد'
                      : '${birthDate!.year}-${birthDate!.month}-${birthDate!.day}',
                  border: const OutlineInputBorder(),
                ),
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime(2000),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    setState(() {
                      birthDate = picked;
                    });
                  }
                },
                validator: (value) {
                  if (birthDate == null) return 'اختر تاريخ الميلاد';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // اسم المستخدم
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'اسم المستخدم',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'اسم المستخدم مطلوب';
                  if (value.startsWith(' ') || value.endsWith(' ')) return 'لا تبدأ أو تنتهي بمسافة';
                  if (value.length < 6 || value.length > 20) return 'الاسم بين 6 و 20 حرف';
                  return null;
                },
                onSaved: (value) => username = value!,
              ),
              const SizedBox(height: 12),

              // البريد الإلكتروني
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'البريد الإلكتروني',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'البريد مطلوب';
                  if (!value.contains('@')) return 'أدخل بريد صالح';
                  return null;
                },
                onSaved: (value) => email = value!,
              ),
              const SizedBox(height: 12),

              // الجنس
              DropdownButtonFormField(
                value: gender,
                items: genders
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
                decoration: const InputDecoration(
                  labelText: 'الجنس',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // كلمة المرور
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: 'كلمة المرور',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'كلمة المرور مطلوبة';
                  if (value.length < 8) return 'يجب أن لا تقل عن 8 أحرف';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // تأكيد كلمة المرور
              TextFormField(
                controller: confirmPasswordController,
                decoration: const InputDecoration(
                  labelText: 'تأكيد كلمة المرور',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'تأكيد كلمة المرور مطلوب';
                  if (value != passwordController.text) return 'كلمة المرور غير متطابقة';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    password = passwordController.text;

                    final newUser = User(
                      name: name,
                      username: username,
                      email: email,
                      gender: gender,
                      birthdate: '${birthDate!.year}-${birthDate!.month}-${birthDate!.day}',
                      passwordHash: hashPassword(password),
                    );

                    bool success = await authService.register(newUser);

                    if (success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('تم إنشاء الحساب بنجاح 🎉')),
                      );
                      Navigator.pop(context); // العودة لصفحة تسجيل الدخول
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('اسم المستخدم موجود مسبقًا')),
                      );
                    }
                  }
                },
                child: const Text('حفظ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
