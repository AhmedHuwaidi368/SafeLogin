bool isValidEmail(String email) {
  return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
}

bool isValidUsername(String username) {
  if (username.startsWith(' ') || username.endsWith(' ')) return false;
  if (username.length < 6 || username.length > 20) return false;
  return true;
}

bool isValidPassword(String password) {
  if (password.length < 8) return false;
  if (!RegExp(r'[A-Z]').hasMatch(password)) return false;
  if (!RegExp(r'[a-z]').hasMatch(password)) return false;
  if (!RegExp(r'[0-9]').hasMatch(password)) return false;
  return true;
}

bool isValidName(String name) {
  if (name.isEmpty || name.length < 3) return false;
  if (RegExp(r'\d').hasMatch(name)) return false;
  return true;
}
