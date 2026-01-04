class AuthService {
  static final List<Map<String, String>> _users = [];

  static bool register(String user, String email, String password) {
    if (_users.any((u) => u['user'] == user)) return false;

    _users.add({
      'user': user,
      'email': email,
      'password': password,
    });

    return true;
  }

  static bool login(String user, String password) {
    return _users.any(
      (u) => u['user'] == user && u['password'] == password,
    );
  }
}
