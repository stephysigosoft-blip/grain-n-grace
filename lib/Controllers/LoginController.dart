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
    showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) {
          return Center(
              child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(strokeWidth: 3)));
        });
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.login;
      FormData formData = FormData.fromMap({
        'usr': userNameController.text.trim(),
        'pwd': passwordController.text.trim(),
      });
      // var body = {
      //   'usr': userNameController.text.trim(),
      //   'pwd': passwordController.text.trim(),
      // };
      Dio dio = Dio();
      if (network) {
        var result = await dio.post(url, data: formData);
        print(result.data);
        if (result.statusCode == 200) {
          // await savename('fullName', result.data['full_name']);
          Get.offAll(() => const Home());
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        if (error.response!.statusCode == 401) {
          showToast(error.response!.data['message']);
        } else {
          showToast(error.response!.data['message']);
        }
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
        if (error.response!.statusCode == 403) {
          Timer(const Duration(seconds: 3),
              () => Get.offAll(() => const Login()));
        }
      } else {
        print(error.toString());
      }
    }
  }

  Future<void> logoutUser() async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.logout;
      print(url);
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
