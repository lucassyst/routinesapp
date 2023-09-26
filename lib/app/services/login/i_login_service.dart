import '../../domain/entities/credential.dart';
import '../../domain/entities/return_data.dart';

abstract class ILoginService {
  Future<ReturnData> login(Credential credential);
}
