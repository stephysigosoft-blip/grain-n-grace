import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/NewCompetitorAnalysis/EditCompetitorAnalysis.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/CompetitorAnalysisController.dart';
import '../../Controllers/HelperController.dart';
import '../../Model/ViewCompetotorAnalysisModel.dart';
import '../../Resource/colors.dart';

import '../PrimaryCustomer/Person.dart';
import '../Widgets/CustomExpantionTile.dart';
import '../Widgets/MySeperator.dart';

import '../Notifications/NotificationsListing.dart';

class ViewCompetitorAnalysis extends StatefulWidget {
  const ViewCompetitorAnalysis({Key? key}) : super(key: key);

  @override
  State<ViewCompetitorAnalysis> createState() => _ViewCompetitorAnalysisState();
}

class _ViewCompetitorAnalysisState extends State<ViewCompetitorAnalysis> {
  bool visible = true;
  ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<CompetitorAnalysisController>().itemCount =
          Get.find<CompetitorAnalysisController>().itemCount + 10;
      Get.find<CompetitorAnalysisController>().startCount =
          Get.find<CompetitorAnalysisController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<CompetitorAnalysisController>().loadMore(true);
      List<Message> data = await Get.find<CompetitorAnalysisController>()
          .viewCompetitorAPICall();
      List<Message> newCustomerList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          newCustomerList.add(e);
        }
        Get.find<CompetitorAnalysisController>()
            .customerList
            .addAll(newCustomerList);
        Get.find<CompetitorAnalysisController>().update();
      }
      print(
          'array length:${Get.find<CompetitorAnalysisController>().customerList.length}');
      Get.find<CompetitorAnalysisController>().loadMore(false);
      Get.find<CompetitorAnalysisController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
        appBar: AppBar(
          backgroundColor: colorPrimary,
          titleSpacing: 0,
          elevation: 1,
          centerTitle: false,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          ),
          title: Text(
            Strings.viewCompetitorAnalysis,
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: 'Poppins-Regular',
                fontWeight: FontWeight.bold),
          ),
          actions: [
            InkWell(
              onTap: () {
                Get.to(NotificationsListing());
              },
              child: Container(
                margin: EdgeInsets.only(right: 15),
                child: Image.asset(
                  'lib/Assets/Images/bell.png',
                  width: 25,
                  height: 25,
                ),
              ),
            )
          ],
        ),
        backgroundColor: bgGray,
        body: Container(
          child: GetBuilder<CompetitorAnalysisController>(
              init: CompetitorAnalysisController(),
              initState: (_) {},
              didChangeDependencies: (state) async {
                await Get.put(HelperContrller()).getCompetitorName().then(
                    (value) =>
                        state.controller?.competitorNameData.addAll(value));
              },
              builder: (controller) {
                return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        width: double.infinity,
                        height: 65,
                        margin: EdgeInsets.only(top: 1.h, left: 15, right: 15),
                        padding: EdgeInsets.only(
                          left: 15,
                          right: 15,
                        ),
                        // margin: EdgeInsets.only(bottom:
                        // 10),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(80)),
                            border: Border.all(color: Colors.grey.shade300)),
                        child: DropdownSearch<String>(
                          popupProps: PopupProps.menu(
                            showSelectedItems: true,
                            showSearchBox: true,
                            // textStyle: TextStyle(
                            //     color: colorPrimary.withOpacity(0.5),
                            //     fontSize: 12,
                            //     fontFamily: 'Poppins-Regular',
                            //     fontWeight: FontWeight.bold),
                          ),
                          items: controller.competitorNameData,
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              label: Text(
                                Strings.competitive_name,
                                style: TextStyle(
                                    color: colorPrimary.withOpacity(0.5),
                                    fontSize: 12,
                                    fontFamily: 'Poppins-Regular',
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          dropdownButtonProps: DropdownButtonProps(
                            icon: Image.asset(
                              'lib/Assets/Images/upanddownarrow.png',
                              height: 14,
                              width: 14,
                              color: Colors.grey.shade900,
                            ),
                          ),
                          onChanged: (value) {
                            controller.competitorName = value!;
                            controller.customerList.clear();
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.viewCompetitorCustomers();
                          },
                          selectedItem: controller.competitorNameData.isNotEmpty
                              ? controller.competitorName
                              : "Choose competitor name",
                        ),
                      ),
                      Expanded(
                          child: controller.isLoading.value
                              ? const Expanded(
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              : SingleChildScrollView(
                                  controller: scrollController,
                                  child: controller.customerList.length == 0
                                      ? Container(
                                          // color: Colors.white,
                                          alignment: Alignment.center,
                                          margin: const EdgeInsets.only(
                                              left: 0, right: 0, top: 100),
                                          child: SafeArea(
                                              child: Stack(
                                            children: <Widget>[
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    alignment: Alignment.center,
                                                    margin:
                                                        const EdgeInsets.only(
                                                            bottom: 50,
                                                            // top: 100,
                                                            left: 40,
                                                            right: 40),
                                                    child: Image.asset(
                                                      "lib/Assets/Images/nodata.png",
                                                    ),
                                                  ),
                                                  Container(
                                                    alignment: Alignment.center,
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          "No Data Found",
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 22,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontFamily:
                                                                'Poppins-Regular',
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 20,
                                                        ),
                                                        Text(
                                                          "There is no data to show",
                                                          style: TextStyle(
                                                              fontFamily:
                                                                  'Poppins-Regular',
                                                              fontSize: 16,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal),
                                                        ),
                                                        const SizedBox(
                                                          height: 3,
                                                        ),
                                                        Text(
                                                          "you right now.",
                                                          style: TextStyle(
                                                              fontFamily:
                                                                  'Poppins-Regular',
                                                              fontSize: 16,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          )))
                                      : Column(
                                          children: [
                                            ListView.builder(
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemBuilder:
                                                  (BuildContext context,
                                                      int i) {
                                                // List<Images> prescriptions =
                                                //     previousPrescriptionsList[index].images;
                                                // if (persons[index].id == "") {
                                                //   visible = false;
                                                // } else {
                                                //   visible = true;
                                                // }

                                                // final String bookingDateFormated =
                                                // formatter.format(previousPrescriptionsList[index].createdAt);
                                                return ExpantionTileCustom(
                                                    editClick: () {
                                                      Get.to(EditCompetitorAnalysis(
                                                              data: controller
                                                                      .customerList[
                                                                  i]))
                                                          ?.then((value) =>
                                                              controller
                                                                  .viewCompetitorCustomers());
                                                    },
                                                    headerBackgroundColor:
                                                        Colors.white,
                                                    iconColor: Colors.black,
                                                    isEditButton: controller
                                                                .customerList[i]
                                                                .docstatus
                                                                .toString() ==
                                                            "0"
                                                        ? true
                                                        : false,
                                                    children: [
                                                      Container(
                                                        alignment:
                                                            Alignment.topLeft,
                                                        color: Colors.white,
                                                        padding:
                                                            EdgeInsets.only(
                                                                bottom: 10,
                                                                top: 10),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        "competitor name",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .competitorName,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 15,
                                                            ),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        "competitive advantage",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .competitiveAdvantage,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 15,
                                                            ),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        Strings.target +
                                                                            " Market",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .targetMarket,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 15,
                                                            ),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        "Marketing Strategies",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .marketingStrategies,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 15,
                                                            ),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        "Product And Services",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .productsAndServices,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 15,
                                                            ),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        "Pricing And Costs",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .pricingAndCosts,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 15,
                                                            ),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        "competitor product-wise off-take quantity",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .competitorProductWiseOffTakeQuantity,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: 15,
                                                            ),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 10,
                                                                      right: 10,
                                                                      bottom:
                                                                          0),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        "Social Media Presence",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  Text(" : ",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .socialMediaPresence,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .end,
                                                                children: [
                                                                  SizedBox(
                                                                    height: 10,
                                                                  ),
                                                                  MySeparator(
                                                                    color:
                                                                        lineColor,
                                                                    height: 1,
                                                                  ),
                                                                  controller.customerList[i]
                                                                              .docstatus
                                                                              .toString() ==
                                                                          "1"
                                                                      ? Container()
                                                                      : Container(
                                                                          height:
                                                                              30,
                                                                          width:
                                                                              70,
                                                                          margin: EdgeInsets.only(
                                                                              top: 10,
                                                                              bottom: 0),
                                                                          // width: double.infinity,
                                                                          alignment:
                                                                              Alignment.centerRight,
                                                                          decoration: BoxDecoration(
                                                                              color: colorPrimary,
                                                                              borderRadius: BorderRadius.circular(30),
                                                                              border: Border.all(color: colorPrimary)),
                                                                          child: TextButton(
                                                                              child: Text(Strings.edit, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: colorPrimary, fontFamily: 'Poppins-Regular', fontWeight: FontWeight.normal)),
                                                                              style: ButtonStyle(
                                                                                  backgroundColor: MaterialStateProperty.all<Color>(lightprimaryColor),
                                                                                  // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                                                                  foregroundColor: MaterialStateProperty.all<Color>(colorPrimary),
                                                                                  fixedSize: MaterialStateProperty.all(const Size(70, 30)),
                                                                                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(
                                                                                    borderRadius: BorderRadius.circular(30.0),
                                                                                    // side: BorderSide(color: colorPrimary),
                                                                                  ))),
                                                                              onPressed: () => {
                                                                                    Get.to(EditCompetitorAnalysis(data: controller.customerList[i]))?.then((value) => controller.viewCompetitorCustomers())
                                                                                  }),
                                                                        ),
                                                                ]),
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                    title: Container(
                                                        child: Column(
                                                      // crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        SizedBox(
                                                          height: 15,
                                                        ),
                                                        Container(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 10,
                                                                  right: 10,
                                                                  bottom: 0),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Expanded(
                                                                flex: 4,
                                                                child: Text(
                                                                    Strings
                                                                        .companyName,
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade600,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                              ),
                                                              Text(" : ",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      fontFamily:
                                                                          "Poppins-Regular")),
                                                              SizedBox(
                                                                width: 5,
                                                              ),
                                                              Expanded(
                                                                flex: 3,
                                                                child: Text(
                                                                    controller
                                                                        .customerList[
                                                                            i]
                                                                        .companyName,
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 10,
                                                        ),
                                                        Container(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 10,
                                                                  right: 10,
                                                                  bottom: 0),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Expanded(
                                                                flex: 4,
                                                                child: Text(
                                                                    "Competitor Type",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade600,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                              ),
                                                              Text(" : ",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      fontFamily:
                                                                          "Poppins-Regular")),
                                                              SizedBox(
                                                                width: 5,
                                                              ),
                                                              Expanded(
                                                                flex: 3,
                                                                child: Text(
                                                                    controller
                                                                        .customerList[
                                                                            i]
                                                                        .competitotType,
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                              ),
                                                            ],
                                                          ),
                                                        ),

                                                        // MySeparator(
                                                        //   color: lineColor,
                                                        //   height: 1,
                                                        // ),
                                                      ],
                                                    )));
                                              },
                                              itemCount: controller
                                                  .customerList.length,
                                            ),
                                            controller.loadMore.value
                                                ? const Center(
                                                    child:
                                                        CircularProgressIndicator(),
                                                  )
                                                : SizedBox()
                                          ],
                                        ),
                                ))
                    ]);
              }),
        ),
      ),
    );
  }
}
