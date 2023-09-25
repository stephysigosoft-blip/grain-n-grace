import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Model/Routeplanmodel.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

class RouteplanController extends GetxController {
  RxBool isLoading = false.obs;
   var loadMore = false.obs;
  RouteplanModel? routeplanModel;
  
   int itemCount = 10;
  int startCount = 0;

  @override
  void onInit() async {
   viewroute();
    super.onInit();
  }
  List<RoutPlan>routeList = [];


  routeplan() async {
    print("called");
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.routeplan;
      Dio dio = Dio();
      var body = {
        "filters":'{"limit":${itemCount},"start":${startCount}}',
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,queryParameters: body);
      if (response.statusCode == 200) {
        RouteplanModel data = RouteplanModel.fromJson(response.data);
        print(response.data);
       return data.message;
      }
      print(response.data);
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        }
      }
      throw Exception(error);
    } 
    return null;
  }

     viewroute() async {
    try {
      isLoading(true);
      List<RoutPlan> data = await routeplan();
      if (data.isNotEmpty) {
        List<RoutPlan> newList = [];
        for (var e in data) {
          newList.add(e);
        }
        routeList.addAll(newList);
        update();
      }
      print('array length:${routeList.length}');
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view salesorder:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }
}
