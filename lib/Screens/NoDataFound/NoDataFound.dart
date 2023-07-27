// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

class NoDataFount extends StatelessWidget {
  const NoDataFount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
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
                  width: 300,
                  height: 200,
                  child: Image(
                    image: AssetImage("lib/Assets/Images/nodata.png"),
                    fit: BoxFit.fill,
                  )),
              SizedBox(
                height: 40,
              ),
              Text(
                "No Result Found",
                style: TextStyle(
                    fontFamily: "Poppins-Regular",
                    fontWeight: FontWeight.w900,
                    fontSize: 24),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "There is no result to show you right now.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: "Poppins-Regular",
                    fontWeight: FontWeight.w500,
                    fontSize: 13),
              ),
              SizedBox(
                height: 90,
              ),
              Container(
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
