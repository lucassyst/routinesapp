import 'dart:convert';

class Credential {
  final String login;
  final String password;

  Credential({required this.login, required this.password});

  Map<String, dynamic> toMap() {
    return {
      'login': login,
      'password': password,
    };
  }

  factory Credential.fromMap(Map<String, dynamic> map) {
    return Credential(
      login: map['login'],
      password: map['password'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Credential.fromJson(String source) =>
      Credential.fromMap(json.decode(source));
}
