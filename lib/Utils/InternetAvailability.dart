import 'package:connectivity_plus/connectivity_plus.dart';

InternetAvailability() async {
  var connectivityResults = await (Connectivity().checkConnectivity());
  if (connectivityResults.contains(ConnectivityResult.mobile)) {
    return true;
  } else if (connectivityResults.contains(ConnectivityResult.wifi)) {
    return true;
  }
  return false;
}
