import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Model/ReadrouteplanModel.dart';
import 'package:grain_n_grace/Model/Routeplanmodel.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

class RouteplanController extends GetxController {
  RxBool isLoading = false.obs;

  ReadrouteplanModel? readrouteplanModel;
  RouteplanModel? routeplanModel;

  @override
  void onInit() async {
    super.onInit();
    readRouteplan();
    routeplan();
  }

  readRouteplan() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.readrouteplan;
      Dio dio = Dio();
      var body = {"fields": '["*"]', "parent": 'Route Plan'};
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        ReadrouteplanModel data = ReadrouteplanModel.fromJson(response.data);
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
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



  routeplan() async {
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.routeplan;
      Dio dio = Dio();
      var body = {
        "fields":'["*"]',
      };
      print(url);
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print(response.data);
      if (response.statusCode == 200) {
        RouteplanModel data = RouteplanModel.fromJson(response.data);
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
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
