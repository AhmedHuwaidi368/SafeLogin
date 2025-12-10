import 'dart:convert';

class User {
  String name;
  String username;
  String passwordHash;
  String email;
  String gender;
  String birthdate; // بصيغة yyyy-MM-dd

  User({
    required this.name,
    required this.username,
    required this.passwordHash,
    required this.email,
    required this.gender,
    required this.birthdate,
  });

  // تحويل الكائن إلى JSON
  Map<String, dynamic> toJson() => {
    'name': name,
    'username': username,
    'passwordHash': passwordHash,
    'email': email,
    'gender': gender,
    'birthdate': birthdate,
  };

  // إنشاء كائن User من JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      username: json['username'],
      passwordHash: json['passwordHash'],
      email: json['email'],
      gender: json['gender'],
      birthdate: json['birthdate'],
    );
  }

  static List<User> listFromJson(String jsonString) {
    final data = json.decode(jsonString) as List;
    return data.map((e) => User.fromJson(e)).toList();
  }

  static String listToJson(List<User> users) {
    final data = users.map((e) => e.toJson()).toList();
    return json.encode(data);
  }
}
