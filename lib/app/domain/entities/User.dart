import 'dart:convert' show json;

class User {
  final String name;
  final String email;
  DateTime? birthDate;
  String? login;
  String? password;

  User({
    required this.name,
    required this.email,
    this.birthDate,
    this.login,
    this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'birthDate': birthDate!.millisecondsSinceEpoch,
      'login': login,
      'password': password,
    };
  }

  Map<String, dynamic> toMapNoSensitive() {
    return {
      'name': name,
      'email': email,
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

  factory User.fromMapNoSensitive(Map<String, dynamic> map) {
    return User(
      name: map['name'],
      email: map['email'],
    );
  }

  String toJsonNoSensitive() => json.encode(toMapNoSensitive());

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(json.decode(source));

  factory User.fromJsonNoSensitive(String source) => User.fromMapNoSensitive(json.decode(source));
}
