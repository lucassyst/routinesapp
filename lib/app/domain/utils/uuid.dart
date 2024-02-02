import 'package:uuid/uuid.dart';

class UuidUtils {
  static String generate() {
    return const Uuid().v4();
  }

  static String generateFourCharacterString() {
    return const Uuid().v4().substring(0, 4);
  }
}
