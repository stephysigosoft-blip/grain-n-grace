import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/InternetAvailability.dart';
import '../Utils/Utils.dart';

class HomeController extends GetxController {
  RxString userName = "".obs;

  @override
  void onInit() {
    getSavedObject('fullName').then((value) => userName.value = value);
    super.onInit();
  }
}
