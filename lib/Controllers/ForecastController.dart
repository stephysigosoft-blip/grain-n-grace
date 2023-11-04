import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Model/ItemwiseForecast.model.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';

class ForecastController extends GetxController {
  RxBool isLoading = false.obs;
  List<Forecastdata> forcastlist = <Forecastdata>[].obs;
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;
  DateTime? month;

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
        "filters":
            '{"limit":"${itemCount}","start":"${startCount}","month":"${DateFormat("MMMM").format(month!)}"}',
      };
      dio.options.headers["Authorization"] = "$token";
      print(url);
      print("eeee${{DateFormat("MMMM").format(month!)}}");
      var response = await dio.get(
        url,
        queryParameters: body,
      );
      print(body);
      print(response.data);
      if (response.statusCode == 200) {
        ItemForecastModel res = ItemForecastModel.fromJson(response.data);
        return res.message;
      }
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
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

  viewForecast() async {
    try {
      isLoading(true);
      update();
      List<Forecastdata> data = await getItemforcast();
      if (data.isNotEmpty) {
        List<Forecastdata> forecastList = [];
        for (var e in data) {
          forecastList.add(e);
        }
        forcastlist.addAll(forecastList);
        update();
      }
      print('array length:${forcastlist.length}');
    } catch (error) {
      if (error is DioException) {
        DioException e = error;
        print('error on view expense:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
      update();
    }
    return null;
  }
}
