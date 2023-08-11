

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

import '../Configs/ApiConfigs.dart';

class CompetitorAnalysisController extends GetxController {

  TextEditingController cmp_adavantage = TextEditingController();
  TextEditingController marketing_strategies = TextEditingController();
  TextEditingController pdtAndServices = TextEditingController();
  TextEditingController pricingAndCosts = TextEditingController();
  TextEditingController cmp_takeQuantity = TextEditingController();
  TextEditingController socialMediaPresence = TextEditingController();


  addClick() {
    if(cmp_adavantage.text.trim().isEmpty) {
      showToast("Please enter your Competitive Advantage");
    }
    else if(marketing_strategies.text.trim().isEmpty) {
      showToast("Please enter Marketing Strategies");
    }
    else if(pdtAndServices.text.trim().isEmpty) {
      showToast("Please enter Product and Services");
    }
    else if(pricingAndCosts.text.trim().isEmpty){
      showToast("Please enter Pricing and Costs");
    }
    else if(cmp_takeQuantity.text.trim().isEmpty) {
      showToast("Please enter Competitor Product Wise off take quantity");
    }
    else if(socialMediaPresence.text.trim().isEmpty){
      showToast("Please enter Social Media Presence");
    }
    else {

    }

  }

  competitorAdd() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.linechart;
      Dio dio = Dio();
      var body = {
        'filters': '{"customer_name":"","year":""}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url,
          queryParameters: body);
      if (response.statusCode == 200) {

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
    }
    return null;
  }





}