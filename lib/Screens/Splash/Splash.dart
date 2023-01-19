import 'dart:async';
import 'dart:io';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/Utils.dart';
import '../Login/Login.dart';



class Splash extends StatefulWidget {
  static String routeName = "/splash";

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
   startTime();
  }

  startTime() async {
    var loginStatus = await getSavedObject("@loginStatus");
    if(loginStatus!=null) {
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
    }
    else {
     Timer(Duration(seconds: 3),
              () =>
           Get.offAll(Login()));

    }

  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(statusBarColor: Colors.transparent));
      return Scaffold(
        body: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.all(0),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("lib/Assets/Images/splash.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
      );
  }
}
