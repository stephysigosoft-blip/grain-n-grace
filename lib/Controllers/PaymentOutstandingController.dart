
import 'package:dio/dio.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/instance_manager.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Model/PaymentOutstandingModel.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

class PaymentOutstandingController extends GetxController{
  List<Customer>customerList = [];
   Customer? customer;
  String customer_name = '';
  String customer_id = '';
  bool isLoading = true;
  List<Message> message = [];

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    // assignCustomerName();
  }
  
  assignCustomerName() async {
    customerList.clear();
    await Get.put(HelperContrller()).customerIdAndName("").then(
            (value) {
              customerList.addAll(value);});
    customer = customerList[0]!;
    customer_id = customerList[0]!.customerId;
    isLoading = false;
    update();

  }

 getPaymentOutstandingReport() async {
    try{
      var token = await getSavedObject("token");
      isLoading = true;
      update();
      var url = ApiConfigs.BASE_URL + ApiEndPoints.paymentOutstandingReport;
      print(url);
      Dio dio = new Dio();
      dio.options.headers["Authorization"] = "$token";
     var  body = {'filters': '{"limit":"500000","start":"0","customer":"$customer_id"}'};

      print(body);
      Response response = await dio.get(url, queryParameters:body);
      print("Status Code :" + response.statusCode.toString());
      if(response.statusCode == 200) {
        isLoading = false;
        print(response);
        PaymentOutstandingModel model = PaymentOutstandingModel.fromJson(response.data);
        message.clear();
        message = model.message;
       update();

      }
      else{
        message.clear();
        update();
      }

    }
    catch(e) {
      message.clear();
      update();
      print(e.toString());
      showToast(e.toString());
    }
 }
}