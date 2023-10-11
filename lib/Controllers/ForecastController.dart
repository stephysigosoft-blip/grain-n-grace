import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';

class ForecastController extends GetxController{

  RxBool isLoading = false.obs;
List forcastlist=[];
 int itemCount = 10;
  int startCount = 0;
    var loadMore = false.obs;

TextEditingController month = TextEditingController();


  Future<String> selectMonth(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 1000)),
    );
    if (date != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(date);
      return formattedDate;
    } else {
      return "";
    }
  }


 getItemforcast() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.itemwiseforcast;
      Dio dio = Dio();
      var body = {
        "filters":'{"limit":"150","start":"0"}',
      };
      dio.options.headers["Authorization"] = "$token";
         print(url);
      var response = await dio.get(
        url,
        queryParameters: body,
      );
   
        print(response.data);
      if (response.statusCode == 200) {
        
        // ForecastModel res =
        //     ForecastModel.fromJson(response.data);
      //  forcastlist = res.data;
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response!.data);
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }
}