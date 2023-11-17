import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/state_manager.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/BrochureModel.dart';
import '../Model/FileModel.dart';
import '../Utils/Utils.dart';
import 'HelperController.dart';


class BrochureController extends GetxController {
  RxBool isLoading = false.obs;
  List<String> brochureList = <String>[].obs;
  var token;

  void onInit() {
    // TODO: implement onInit
    getToken();
    super.onInit();
  }


  getBrochures() async {
    brochureList.clear();
    isLoading(true);

    try {
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getBrochures;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "token b93a3c6496ca9e6:1867cb45bdedb69";
      var response = await dio.get(url, queryParameters: {
        "fields": '["*"]',
        // "filters": '[["default","=",0]]'
      });
      print(response.data);
      List<dynamic> jsonData = response.data['data'];
      if (response.statusCode == 200) {
        brochureList.clear();
        jsonData
            .map((e) => brochureList.add(e['brochure']))
            .toList();
        isLoading(false);
        log(brochureList.first);
        update();
      }
    } catch (error) {
      isLoading(false);
      showErrorMessage(error);
      rethrow;
    }
  }

  Future<void> getToken() async {
    token = await getSavedObject("token");
    getBrochures();
    log(token.toString());
  }

}
