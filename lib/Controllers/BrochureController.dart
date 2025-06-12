import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/state_manager.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../Configs/ApiConfigs.dart';
import '../Utils/Utils.dart';

class BrochureController extends GetxController {
  RxBool isLoading = false.obs;
  List<String> brochureList = <String>[].obs;
  var token;
  Dio dio = Dio();
  String filePath = '';

  void onInit() {
    getToken();
    // getBrochures();
    super.onInit();
  }

  getBrochures() async {
    brochureList.clear();
    isLoading(true);
    try {
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getBrochures;
      print(url);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url);
      print(token);
      List<dynamic> jsonData = response.data['message'];
      if (response.statusCode == 200) {
        brochureList.clear();
        print(response.data);
        jsonData.map((e) => brochureList.add(e['brochure'])).toList();
        isLoading(false);
        print(brochureList.length);
        print(brochureList[0].toString());
        String fileName =
            brochureList.first.split('/').last.replaceAll(' ', '');
        await downloadPDF(fileName);
        log(brochureList.first);
        update();
      }
    } catch (error) {
      rethrow;
    }finally{
      isLoading(false);
      update();
    }
  }

  Future<void> getToken() async {
    token = await getSavedObject("token");
    getBrochures();
    log(token.toString());
  }

  Future<void> downloadPDF(String fileName) async {
    try {
      Directory directory = Directory('/storage/emulated/0/Download');
      filePath = '${directory.path}/$fileName';
      File file = File(filePath);
      if (file.existsSync()) {
        filePath = file.path;
        return;
      }
      dio.options.headers["Authorization"] = "$token";
      final res = await dio.download(
          ApiConfigs.BASE_URL.replaceAll("/api/", '') + brochureList.first,
          filePath);
      if (res.statusCode == 200) {
        print('Downloaded $fileName to $filePath');
      }
    } catch (error) {
      showToast('Failed to download $fileName: $error');
    }
  }
}
