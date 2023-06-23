import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Screens/NoInternetConnection/NoInternetConnection.dart';


class NetworkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NetworkController>(() => NetworkController());
  }
}

class NetworkController extends GetxController {
  @override
  void onInit() {
    initConnectivity();
    connectivitySubscription =
        connectivity.onConnectivityChanged.listen(updateConnectionStatus);
    super.onInit();
  }

  var connectionStatus = 0.obs;
  final Connectivity connectivity = Connectivity();

  StreamSubscription<ConnectivityResult>? connectivitySubscription;

  Future<void> initConnectivity() async {
    try {
      ConnectivityResult result = await connectivity.checkConnectivity();
      return updateConnectionStatus(result);
    } on PlatformException catch (e) {
      print(e.toString());
    }
  }

  updateConnectionStatus(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.wifi:
        connectionStatus.value = 1;
        Get.back();
        return;
      case ConnectivityResult.mobile:
        connectionStatus.value = 2;
        Get.back();
        return;
      case ConnectivityResult.none:
        Get.to(() => const NoInternetConnection());
        connectionStatus.value = 0;
        break;
      default:
        Get.to(() => const NoInternetConnection());
        break;
    }
  }

  @override
  void onClose() {}
}
