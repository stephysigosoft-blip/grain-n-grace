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

  @override
  void dispose() {
    passwordController.dispose();
    userNameController.dispose();
    super.dispose();
  }

  Future<void> loginUser() async {
    showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) {
          return Center(
              child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: const BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  width: 50,
                  height: 50,
                  child: const CircularProgressIndicator(strokeWidth: 3)));
        });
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
        if (result.statusCode == 200) {
          await savename('fullName', result.data['full_name']);
          await savename('token', 'token 4d201f78c4d7e84:bfd534b2f37345f');
          userNameController.clear();
          passwordController.clear();
          Get.offAll(() => const Home());
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        showToast(error.response!.data['message']);
      } else {
        showToast(error.toString());
      }
    } finally {
      Get.back();
    }
  }

  Future<void> checkUserStatus() async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.userStatus;
      Dio dio = Dio();
      if (network) {
        var result = await dio.get(url);
        if (result.statusCode == 200) {
          Timer(const Duration(seconds: 3), () => Get.offAll(const Home()));
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        if (error.response!.statusCode == 403) {
          Timer(const Duration(seconds: 3),
              () => Get.offAll(() => const Login()));
        }
      }
    }
  }

  Future<void> logoutUser() async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.logout;
      Dio dio = Dio();
      if (network) {
        var result = await dio.get(url);
        if (result.statusCode == 200) {
          Get.offAll(const Login());
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        showToast(error.response!.data['message']);
      } else {
        print(error.toString());
      }
    }
  }
}
