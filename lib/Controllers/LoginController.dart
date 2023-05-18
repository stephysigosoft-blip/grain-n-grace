import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/route_manager.dart';
import 'package:grain_n_grace/Screens/Home/Home.dart';
import 'package:grain_n_grace/Utils/InternetAvailability.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

import '../Configs/ApiConfigs.dart';
import '../Screens/Login/Login.dart';

class LoginController extends GetxController {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Future<void> loginUser() async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.login;
      FormData formData = FormData.fromMap({
        'usr': userNameController.text.trim(),
        'pwd': passwordController.text.trim(),
      });
      Dio dio = Dio();
      if (network) {
        var result = await dio.post(url, data: formData);
        print(result.data);
        if (result.statusCode == 200) {
          await savename('fullName', result.data['full_name']);
          Get.offAll(() => const Home());
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        if (error.response!.statusCode == 401) {
          showToast(error.response!.data['message']);
        }
      }
    }
  }

  Future<void> checkUserStatus() async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.userStatus;
      print(url);
      Dio dio = Dio();
      if (network) {
        var result = await dio.get(url);
        print(result.data);
        if (result.statusCode == 200) {
          Timer(const Duration(seconds: 3), () => Get.offAll(const Home()));
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        print(error.response!.data);
        if (error.response!.statusCode == 403) {
          Timer(const Duration(seconds: 3),
              () => Get.offAll(() => const Login()));
        }
      }
    }
  }
}
