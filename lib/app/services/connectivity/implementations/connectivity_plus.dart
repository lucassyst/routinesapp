import 'package:connectivity_plus/connectivity_plus.dart';

import '../i_connectivity.dart';

class ConnectivityPlusService extends IConnectivityService {
  @override
  Future<bool> isOnline() async {
    final result = await Connectivity().checkConnectivity();
    return result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi;
  }
}
