import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/InternetController.dart';
import 'package:grain_n_grace/Controllers/LoginController.dart';
import 'package:grain_n_grace/Screens/Home/Home.dart';

import '../../Utils/Utils.dart';
import '../Login/Login.dart';

class Splash extends StatefulWidget {
  static String routeName = "/splash";

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  // LoginController loginController = Get.put(LoginController());
  @override
  void initState() {
    super.initState();
    startTime();
    // loginController.checkUserStatus();
  }

  startTime() async {
    var token = await getSavedObject("token");
    var url = await getSavedObject("baseUrl") ?? "";
    ApiConfigs.BASE_URL = url;
    if (token != null) {
      Timer(const Duration(seconds: 3), () => Get.offAll(const Home()));
      /* Timer(Duration(seconds: 3),
              () =>
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (context) => SelectLanguage())));*/
      // Navigator.pushAndRemoveUntil<dynamic>(
      //   context,
      //   MaterialPageRoute<dynamic>(
      //     builder: (BuildContext context) => TabsPage(selectedIndex: 0),
      //   ),
      //       (
      //       route) => false, //if you want to disable back feature set to false
      // );
    } else {
      Timer(const Duration(seconds: 3), () => Get.offAll(const Login()));
    }
  }

  @override
  Widget build(BuildContext context) {
    NetworkController networkController=Get.put(NetworkController());
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.all(0),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/Assets/Images/splash.png"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
