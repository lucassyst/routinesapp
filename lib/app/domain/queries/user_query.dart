
String infoUser(String token) {
  return '''
    query {
      info(token: "$token") {
        name
        email
      }
    }
  ''';
}

