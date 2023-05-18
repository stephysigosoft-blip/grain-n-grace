import 'package:get/get.dart';
import 'package:grain_n_grace/Utils/InternetAvailability.dart';

class LoginController extends GetxController {
  Future<void> loginWithOTP() async {
    try {
      bool network = await InternetAvailability();
      // var url = ApiEndPoints.loginWithOTP;
      // FormData formData = FormData.fromMap({
      //   'usr': "",
      //   'pwd': "",
      // });
    } catch (err) {}
  }
}
