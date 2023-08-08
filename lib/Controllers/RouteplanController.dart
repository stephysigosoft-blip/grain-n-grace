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
      routeplan();
    super.onInit();
  }
  List<RoutPlan>routeList = [];


  routeplan() async {
    print("called");
    try {
      isLoading(true);
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.routeplan;
      Dio dio = Dio();
      var body = {
        "filters":'{"limit":50,"start":0}',
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,queryParameters: body);
      if (response.statusCode == 200) {
        RouteplanModel data = RouteplanModel.fromJson(response.data);
        routeList=data.message;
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
    } finally {
      isLoading(false);
    }
    return null;
  }
}
