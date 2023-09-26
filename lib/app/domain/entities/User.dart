import 'dart:convert';

class User {
  final String name;
  final String email;
  final DateTime birthDate;
  final String login;
  final String password;

  User({
    required this.name,
    required this.email,
    required this.birthDate,
    required this.login,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'birthDate': birthDate.millisecondsSinceEpoch,
      'login': login,
      'password': password,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'],
      email: map['email'],
      birthDate: DateTime.fromMillisecondsSinceEpoch(map['birthDate']),
      login: map['login'],
      password: map['password'],
    );
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(json.decode(source));
}
