import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/diagnostics.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Resource/colors.dart';

import '../Resource/Strings.dart';

class MyTabController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController controller;
  final List<Tab> myTabs = <Tab>[
    Tab(
      child: Container(
        height: 35,
        decoration: BoxDecoration(
          border: Border.all(color: colorPrimary),
          borderRadius: BorderRadius.circular(100),
        ),
        child: Center(
          child: Text(
            Strings.cash,
            style: TextStyle(
              fontFamily: "Poppins-Regular",
            ),
          ),
        ),
      ),
    ),
    Tab(
      child: Container(
        height: 35,
        decoration: BoxDecoration(
          border: Border.all(color: colorPrimary),
          borderRadius: BorderRadius.circular(100),
        ),
        child: Center(
          child: Text(
            Strings.cheque,
            style: TextStyle(
              fontFamily: "Poppins-Regular",
            ),
          ),
        ),
      ),
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    controller = TabController(vsync: this, length: myTabs.length);
  }

  @override
  void onClose() {
    controller.dispose();
    super.onClose();
  }
}
