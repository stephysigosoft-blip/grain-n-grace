import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:grain_n_grace/Utils/InternetAvailability.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

class NoInternetConnection extends StatefulWidget {
  const NoInternetConnection({Key? key}) : super(key: key);

  @override
  State<NoInternetConnection> createState() => _NoInternetConnectionState();
}

class _NoInternetConnectionState extends State<NoInternetConnection> {
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
        appBar: AppBar(
          backgroundColor: bgGray,
          titleSpacing: 0,
          elevation: 0,
          centerTitle: false,
          leading: InkWell(
            onTap: () {
              Navigator.of(context).pop(true);
            },
            child: const Icon(
              Icons.arrow_back_ios,
              color: Color(0xff554625),
            ),
          ),
        ),
        backgroundColor: bgGray,
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 80,
              ),
              Container(
                  width: 200,
                  height: 200,
                  child: Image(
                    image: AssetImage("lib/Assets/Images/nointernet.png"),
                    fit: BoxFit.fill,
                  )),
              SizedBox(
                height: 40,
              ),
              Text(
                Strings.nointernet,
                style: TextStyle(
                    fontFamily: "Poppins-Regular",
                    fontWeight: FontWeight.w900,
                    fontSize: 24),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Please check your internet connection and try \nagain.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: "Poppins-Regular",
                    fontWeight: FontWeight.w500,
                    fontSize: 13),
              ),
              SizedBox(
                height: 90,
              ),
              InkWell(
                onTap: () {
                  InternetAvailability().then((intenet) {
                    if (intenet) {
                      Get.back();
                      setState(() {});
                    } else {
                      connectivityDialog(context);
                    }
                  });
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  width: MediaQuery.of(context).size.width,
                  height: 40,
                  decoration: BoxDecoration(
                      color: colorPrimary,
                      borderRadius: BorderRadius.circular(100)),
                  child: Center(
                    child: Text(
                      Strings.tryagain,
                      style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Poppins-Regular",
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

void connectivityDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("No connection"),
        content: Text(
          "Please check your internet connectivity",
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Poppins-Regular',
            fontSize: 12,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(
              "OK",
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Poppins-Regular',
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );
}

}
