import 'package:routines_app/app/domain/entities/user.dart';

import '../../domain/entities/credential.dart';
import '../../domain/entities/return_data.dart';

abstract class ILoginService {
  Future<ReturnData> login(Credential credential);
  Future<ReturnData> signup(User user);
}
