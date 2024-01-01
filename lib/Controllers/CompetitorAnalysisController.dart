import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

import '../Configs/ApiConfigs.dart';
import '../Model/ViewCompetotorAnalysisModel.dart';

class CompetitorAnalysisController extends GetxController {
  RxBool isLoading = false.obs;

  TextEditingController companyNameController = TextEditingController();
  TextEditingController competitor_name = TextEditingController();
  TextEditingController cmp_adavantage = TextEditingController();
  TextEditingController target_market = TextEditingController();
  TextEditingController marketing_strategies = TextEditingController();
  TextEditingController pdtAndServices = TextEditingController();
  TextEditingController pricingAndCosts = TextEditingController();
  TextEditingController cmp_takeQuantity = TextEditingController();
  TextEditingController socialMediaPresence = TextEditingController();

  List<String> competitorNameData = <String>[].obs;
  List<String> competitorTypeData = <String>[].obs;
  List<Message> customerList = <Message>[].obs;

  String competitorName = '';
  String competitor_type = '';

  int i = 0;
  int itemCount = 10;
  int startCount = 0;
  var loadMore = false.obs;

  List<String> competitorList = <String>[].obs;
  // Message? data;
  //
  // CompetitorAnalysisController(this.data);
  String competitorname = '';
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    competitorListAPI();
    getComapnyName();
  }

  addClick() {
    if (competitor_type == "") {
      showToast("Please choose competitor type");
    } else if (competitor_name.text.trim().isEmpty) {
      showToast("Please enter your Competitor name");
    } else if (cmp_adavantage.text.trim().isEmpty) {
      showToast("Please enter your Competitive Advantage");
    } else if (target_market.text.trim().isEmpty) {
      showToast("Please enter Target market");
    } else if (marketing_strategies.text.trim().isEmpty) {
      showToast("Please enter Marketing Strategies");
    } else if (pdtAndServices.text.trim().isEmpty) {
      showToast("Please enter Product and Services");
    } else if (pricingAndCosts.text.trim().isEmpty) {
      showToast("Please enter Pricing and Costs");
    } else if (cmp_takeQuantity.text.trim().isEmpty) {
      showToast("Please enter Competitor Product Wise off take quantity");
    } else if (socialMediaPresence.text.trim().isEmpty) {
      showToast("Please enter Social Media Presence");
    } else {
      if (competitorname != '') {
        competitorEdit();
      } else {
        competitorAdd();
      }
    }
  }

  Future<void> getComapnyName() async {
    var comapnyname = await getSavedObject("companyname");
    print(comapnyname);
    companyNameController.text = comapnyname.toString();
    update();
  }

  competitorListAPI() async {
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.getCompetitorList;
      Dio dio = Dio();
      dio.options.headers["Authorization"] = "$token";
      var response = await dio
          .get(url, queryParameters: {'filters': '{"limit": 50, "start": 0}'});
      if (response.statusCode == 200) {
        response.data["message"]
            .map((e) => competitorList.add(e.toString()))
            .toList();
        print(competitorList.first);
        update();
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print(e.response!.data);
        if (e.response!.statusCode == 404) {
          showToast("Error 404 ");
        } else {
          showToast(e.response!.data["exception"]);
        }
      }
      throw Exception(error);
    }
    return null;
  }

  competitorAdd() async {
    showDialog(
        context: Get.context!,
        builder: (context) {
          return Center(
              child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(10),
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator()));
        });
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL + ApiEndPoints.addCompetitor;
      Dio dio = Dio();
      var body = {
        "company_name": companyNameController.text.toString(),
        "competitor_name": competitor_name.text.toString(),
        "competitive_advantage": cmp_adavantage.text.toString(),
        "target_market": target_market.text.toString(),
        "marketing_strategies": marketing_strategies.text.toString(),
        "competitot_type": competitor_type,
        "products_and_services": pdtAndServices.text.toString(),
        "pricing_and_costs": pricingAndCosts.text.toString(),
        "competitor_product_wise_off_take_quantity":
            cmp_takeQuantity.text.toString(),
        "social_media_presence": socialMediaPresence.text.toString()
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      if (response.statusCode == 200) {
        showToast("Competitor analysis added successfully");
        Get.back();
        Get.back();
      }
    } catch (error) {
      Get.back();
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

  competitorEdit() async {
    showDialog(
        context: Get.context!,
        builder: (context) {
          return Center(
              child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(10),
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator()));
        });
    try {
      var token = await getSavedObject("token");
      var url = ApiConfigs.BASE_URL +
          ApiEndPoints.addCompetitor +
          "/" +
          competitorname;
      Dio dio = Dio();
      var body = {
        "company_name": companyNameController.text.toString(),
        "competitor_name": competitor_name.text.toString(),
        "competitive_advantage": cmp_adavantage.text.toString(),
        "target_market": target_market.text.toString(),
        "marketing_strategies": marketing_strategies.text.toString(),
        "competitot_type": competitor_type,
        "products_and_services": pdtAndServices.text.toString(),
        "pricing_and_costs": pricingAndCosts.text.toString(),
        "competitor_product_wise_off_take_quantity":
            cmp_takeQuantity.text.toString(),
        "social_media_presence": socialMediaPresence.text.toString()
      };
      print(body);
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.put(url, data: body);
      if (response.statusCode == 200) {
        showToast("Competitor analysis updated successfully");
        Get.back();
        Get.back();
      }
    } catch (error) {
      Get.back();
      if (error is DioError) {
        DioError e = error;
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['exception']);
        }
      }
      throw Exception(error);
    }
    return null;
  }

  viewCompetitorAPICall() async {
    try {
      isLoading(true);
      // customerList.clear();
      var token = await getSavedObject("token") ?? "";
      print(competitorName);
      var url = ApiConfigs.BASE_URL + ApiEndPoints.viewCompetitorAnalysis;
      Dio dio = Dio();
      var body = {
        'filters':
            '{"competitor_name": "$competitorName","limit":"$itemCount","start":"$startCount"}'
      };
      dio.options.headers["Authorization"] = "$token";
      var response = await dio.get(url, queryParameters: body);
      print("body " + body.toString());
      if (response.statusCode == 200) {
        ViewCompetotorAnalysisModel result =
            ViewCompetotorAnalysisModel.fromJson(response.data);
        // customerList = result.message;
        print("data " + response.data.toString());
        isLoading(false);
        // update();
        return result.message;
      }
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view customer:${e.response!.data}');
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

  viewCompetitorCustomers() async {
    customerList.clear();
    itemCount = 10;
    startCount = 0;
    try {
      isLoading(true);
      List<Message> data = await viewCompetitorAPICall();
      if (data.isNotEmpty) {
        List<Message> newSalesList = [];
        for (var e in data) {
          newSalesList.add(e);
        }
        customerList.addAll(newSalesList);
      }
      update();
      print('array lengths:${customerList.length}');
    } catch (error) {
      if (error is DioError) {
        DioError e = error;
        print('error on view customer:${e.response!.data}');
        if (e.response!.statusCode == 404) {
          showToast("Error 404");
        } else {
          showToast(e.response!.data['message']);
        }
      }
      throw Exception(error);
    } finally {
      isLoading(false);
    }
    return null;
  }
}
