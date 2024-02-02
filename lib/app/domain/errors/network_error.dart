import 'package:routines_app/app/domain/localization/localization.dart';

abstract class ConnectionError {
  final String message;

  ConnectionError(this.message);
}

class NoConnectionError implements ConnectionError {
  @override
  final String message;

  NoConnectionError() : message = 'errors.no_connection'.translate();
}
