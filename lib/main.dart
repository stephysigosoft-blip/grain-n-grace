import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';

import 'Resource/colors.dart';

import 'Screens/Splash/Splash.dart';

import 'Utils/Utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Upgrader.clearSavedSettings();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Grain N Grace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        inputDecorationTheme: InputDecorationTheme(
          border:
              OutlineInputBorder(borderSide: BorderSide(color: colorPrimary)),
          // enabledBorder:
          //     OutlineInputBorder(borderSide: BorderSide(color: colorPrimary)),
          // focusedBorder: OutlineInputBorder(
          //     borderSide: BorderSide(color: colorPrimary))
        ),
        dividerColor: Colors.transparent,
        scaffoldBackgroundColor: Colors.white,
        primaryColor: colorPrimary,
        fontFamily: "Poppins-Regular",
        colorScheme: ColorScheme.fromSwatch(
                primarySwatch: getMaterialColor(colorPrimary))
            .copyWith(background: Colors.white),
      ),
      initialRoute: isInDebugMode ? Splash.routeName : Splash.routeName,
      routes: {
        Splash.routeName: (context) => Splash()
        // Splash.routeName: (context) => CustomerDetails(),
        // Splash.routeName: (context) => ViewExpenseReimbursement(),
      },
      // navigatorObservers: <NavigatorObserver>[MyRouteObserver()],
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

MaterialColor getMaterialColor(Color color) {
  final int red = color.red;
  final int green = color.green;
  final int blue = color.blue;

  final Map<int, Color> shades = {
    50: Color.fromRGBO(red, green, blue, .1),
    100: Color.fromRGBO(red, green, blue, .2),
    200: Color.fromRGBO(red, green, blue, .3),
    300: Color.fromRGBO(red, green, blue, .4),
    400: Color.fromRGBO(red, green, blue, .5),
    500: Color.fromRGBO(red, green, blue, .6),
    600: Color.fromRGBO(red, green, blue, .7),
    700: Color.fromRGBO(red, green, blue, .8),
    800: Color.fromRGBO(red, green, blue, .9),
    900: Color.fromRGBO(red, green, blue, 1),
  };

  return MaterialColor(color.value, shades);
}
