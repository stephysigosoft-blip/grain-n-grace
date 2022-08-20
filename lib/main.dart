import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
<<<<<<< HEAD
import 'package:shared_preferences/shared_preferences.dart';

import 'Resource/colors.dart';
import 'Screens/Feedback/ReviewFeedback.dart';
=======
import 'package:grain_n_grace/Screens/Brochures/Brochures.dart';
import 'package:grain_n_grace/Screens/Feedback/FeedbackScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Resource/colors.dart';
import 'Screens/Login/Login.dart';
import 'Screens/PrimaryCustomer/NewPrimaryCustomer.dart';
>>>>>>> 66e5c6d34acfc5f6c085957c15b92a563c127260
import 'Screens/Splash/Splash.dart';
import 'Utils/Utils.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grain n Grace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: colorPrimary,
        backgroundColor: Colors.white,
        fontFamily: "Poppins",
        textTheme: TextTheme(
          bodyText2: const TextStyle(
            fontSize: 14.0,
          ),
          bodyText1: TextStyle(
            fontSize: 14.0,
            color: colorPrimary,
          ),
        ),
        primarySwatch: Colors.brown,

      ),
      initialRoute: isInDebugMode ? Splash.routeName : Splash.routeName,
      routes: {
<<<<<<< HEAD
        Splash.routeName: (context) => ReviewFeedback(),
=======
        Splash.routeName: (context) => Brochures(),
>>>>>>> 66e5c6d34acfc5f6c085957c15b92a563c127260
      },
      navigatorObservers: <NavigatorObserver>[MyRouteObserver()],
      builder: EasyLoading.init(),
    );
  }
}

class MyRouteObserver extends RouteObserver {

  void saveLastRoute(String lastRoute) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('last_route', lastRoute);
  }
}
