import 'dart:async';
import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/InternetController.dart';
import 'package:grain_n_grace/Controllers/LoginController.dart';
import 'package:grain_n_grace/Model/MaintenanceModel.dart';
import 'package:grain_n_grace/Screens/Home/Home.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/colors.dart';
import '../../Utils/Utils.dart';
import '../Login/Login.dart';

class Splash extends StatefulWidget {
  static String routeName = "/splash";

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  NetworkController networkController = Get.put(NetworkController());
  LoginController loginController = Get.put(LoginController());
  @override
  void initState() {
    super.initState();
    checkMaintenance();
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

  checkMaintenance() async {
    try {
      var apiname =
          "https://ourworks.co.in/sigo-apps-backend/public/api/admin/grain_n_graceData";
      Dio dio = new Dio();
      Response response = await dio.get(apiname);

      if (response.statusCode == 200) {
        MaintenanceModel maintenanceModel =
            MaintenanceModel.fromJson(response.data);
        if (maintenanceModel.data.settings[0].maintenance == 1) {
          String reason = maintenanceModel.data.settings[0].maintenanceReason;
          AwesomeDialog(
              context: context,
              dialogType: DialogType.warning,
              headerAnimationLoop: false,
              animType: AnimType.topSlide,
              dismissOnBackKeyPress: false,
              dismissOnTouchOutside: false,
              closeIcon: Icon(
                Icons.close_fullscreen_outlined,
                color: colorPrimary,
              ),
              title: 'Maintenance',
              btnOk: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorPrimary,
                ),
                onPressed: () {
                  SystemNavigator.pop();
                },
                child: Center(
                  child: Text("OK",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          fontWeight: FontWeight.w600)),
                ),
              ),
              body: Padding(
                  padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
                  child: Column(children: <Widget>[
                    Center(
                      child: Text(
                        reason,
                        style: TextStyle(
                            fontStyle: FontStyle.normal,
                            fontFamily: 'Poppins-Regular',
                            fontSize: 12.0),
                      ),
                    ),
                  ])),
              btnOkOnPress: () {})
            ..show();
        } else {
          startTime();
        }
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.connectionError) {
        print('socket exeption');
        startTime();
      }
      print(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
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
