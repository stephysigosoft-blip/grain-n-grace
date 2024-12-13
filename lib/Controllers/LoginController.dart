import 'dart:async';
import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/route_manager.dart';
import 'package:grain_n_grace/Screens/Home/Home.dart';
import 'package:grain_n_grace/Utils/InternetAvailability.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:path_provider/path_provider.dart';

import '../Configs/ApiConfigs.dart';
import '../Screens/Login/Login.dart';

class LoginController extends GetxController {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Dio dio = Dio();

  @override
  void dispose() {
    passwordController.dispose();
    userNameController.dispose();
    super.dispose();
  }

  @override
  void onInit() {
    addCookiesonRequest();
    super.onInit();
  }

  addCookiesonRequest() async {
    Directory appPath = await getApplicationDocumentsDirectory();
    var cookieJar = PersistCookieJar(
        ignoreExpires: true, storage: FileStorage(appPath.path + '/.cookies/'));
    dio.interceptors.add(CookieManager(cookieJar));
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

      if (network) {
        var result = await dio.post(url, data: formData);
        print(result);
        if (result.statusCode == 200) {
          print(result.data);
          if (result.data['redirect_to'] == null) {
            await savename('fullName', result.data['full_name'] ?? 'Hi user');
            await savename('employeeCode', userNameController.text.trim());
            await savename('designation', "");
            await getToken(userNameController.text.trim());
            userNameController.clear();
            passwordController.clear();
            Get.offAll(() => const Home());
          } else {
            // await launchUrl(Uri.parse(result.data['redirect_to']),);
            showToast(
                "Your password has been changed the by admin. Please contact admin for more details.");
          }
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        print(error.response?.data);
        showToast(error.response?.data['message'].runtimeType == String
            ? error.response?.data['message']
            : 'Oops Something went wrong try again !');
      } else {
        showToast("login${error.toString()}");
      }
    } finally {
      Get.back();
    }
  }

  Future<void> checkUserStatus() async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.userStatus;
      if (network) {
        var result = await dio.get(url);
        if (result.statusCode == 200) {
          // Timer(const Duration(seconds: 3), () => Get.offAll(const Home()));
          print('user found');
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        print(error.response.toString());
        if (error.response == null || error.response?.statusCode == 403) {
          Timer(const Duration(seconds: 2),
              () => Get.offAll(() => const Login()));
        }
      }
    }
  }

  Future<void> getToken(
    String email,
  ) async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getToken;
      if (network) {
        var body = {'filters': '{"user": "$email"}'};
        var result = await dio.get(url, queryParameters: body);
        if (result.statusCode == 200) {
          print(result.data);
          print(result.data['message'].runtimeType);
          if (result.data['message'] != null &&
              result.data['message'].runtimeType == List<dynamic>) {
            await savename('token',
                'token ${result.data['message'][0]['token_key']}:${result.data['message'][0]['secret_code']}');
            await savename('Basic',
                '${result.data['message'][0]['token_key']}:${result.data['message'][0]['secret_code']}');
            print('Basic${await getSavedObject('Basic')}');
            print('token${await getSavedObject('token')}');
            print('api success');
          } else {
            print('else condition');
            // showToast(
            //     'Token generation failed. Please visit the ERPNext website and enable permissions.');
            throw Exception(
                'Token generation failed. Please visit the ERPNext website and enable permissions.');
          }
        }
      } else {
        showToast("No internet");
      }
    } catch (error) {
      if (error is DioError) {
        print('getToken dio ${error.response!.data['exception']}');
        showToast(error.response!.data['exception'].runtimeType == String
            ? error.response!.data['exception']
            : "Oops Something went wrong try again !");
      } else {
        print('getToken ${error.toString()}');
      }
      rethrow;
    }
  }

  Future<void> logoutUser() async {
    try {
      bool network = await InternetAvailability();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.logout;
      if (network) {
        var result = await dio.get(url);
        if (result.statusCode == 200) {
          await clearStorage();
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
