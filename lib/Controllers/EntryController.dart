



import 'package:dio/dio.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

import '../Model/PaymentEntryModel.dart';

class EntryController extends GetxController {
  String fromDate = '';
  String toDate = '';
  String customerName = '';
  String limit = '';
  List<Message> message = [];





  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getEntry();
  }

  Future<PaymentEntryModel> getEntry() async  {

    try {
      var token = await getSavedObject("token");
    var url = ApiConfigs.BASE_URL + ApiEndPoints.paymentEntry;

    var body = {
    'filters': '{"from_date":"$fromDate","to_date":"$toDate","customer_name":"$customerName","limit":"$limit","start":"0"}'
    };

    Dio dio = new Dio();
    dio.options.headers["Authorization"] = "$token";
    var response = await dio.get(url,queryParameters: body);
    PaymentEntryModel paymentEntryModel = PaymentEntryModel.fromJson(response.data);
    if(response.statusCode == 200) {
    message = paymentEntryModel.message;
    update();


    }
    return paymentEntryModel;
  }
  catch(error) {
    if (error is DioError) {
    DioError e = error;
    if (e.response!.statusCode == 404) {
    showToast("Error 404");
    }
    }
    throw Exception(error);
    }

  }




}