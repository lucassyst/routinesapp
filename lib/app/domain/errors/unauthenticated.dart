
import 'package:routines_app/app/domain/localization/localization.dart';

abstract class IUnauthenticatedError {
  final String message;

  IUnauthenticatedError(this.message);
}

class UnauthenticatedError implements IUnauthenticatedError {
  @override
  final String message;

  UnauthenticatedError() : message = 'errors.unauthenticated'.translate();
}
