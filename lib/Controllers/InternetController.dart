import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Screens/NoInternetConnection/NoInternetConnection.dart';

class NetworkController extends GetxService {
  @override
  void onInit() {
    initConnectivity();
    connectivitySubscription = connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> results) {
      updateConnectionStatus(results.first);
    });
    super.onInit();
  }

  var connectionStatus = 0.obs;
  final Connectivity connectivity = Connectivity();

  StreamSubscription<List<ConnectivityResult>>? connectivitySubscription;

  Future<void> initConnectivity() async {
    try {
      List<ConnectivityResult> results = await connectivity.checkConnectivity();
      return updateConnectionStatus(results.first);
    } on PlatformException catch (e) {
      debugPrint(e.toString());
    }
  }

  bool backOnline = false;
  updateConnectionStatus(ConnectivityResult result) {
    ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
    switch (result) {
      case ConnectivityResult.wifi:
        connectionStatus.value = 1;
        if (backOnline) {
          Get.back();
          backOnline = false;
        }
        return;
      case ConnectivityResult.mobile:
        connectionStatus.value = 2;
        if (backOnline) {
          Get.back();
          backOnline = false;
        }
        return;
      case ConnectivityResult.none:
        Get.to(() => const NoInternetConnection());
        backOnline = true;
        break;
      default:
        Get.to(() => const NoInternetConnection());
        backOnline = true;
        connectionStatus.value = 0;
        break;
    }
  }
}
