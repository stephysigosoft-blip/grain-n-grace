// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/TodaysVisit/CustomTodaysList.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/ReportController.dart';
import '../../Model/TodayVisitModel.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Pdf Viewer/PdfViewer.dart';
import '../Widgets/GradientButton.dart';

class TodaysVisitView extends StatefulWidget {
  const TodaysVisitView({Key? key}) : super(key: key);

  @override
  State<TodaysVisitView> createState() => _TodaysVisitView();
}

class _TodaysVisitView extends State<TodaysVisitView> {
  bool visible = true;
  String fromMonth = "";
  String toMonth = "";
  bool loading = true;

  String month = '';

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
      Get.find<ReportController>().itemCount =
          Get.find<ReportController>().itemCount + 10;
      Get.find<ReportController>().startCount =
          Get.find<ReportController>().startCount + 10;
      loadMoreItems();
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ReportController>().loadMore(true);
      List<TodayVisitData> data =
          await Get.find<ReportController>().viewTodayVisitAPICall();
      List<TodayVisitData> newStockList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          newStockList.add(e);
        }
        Get.find<ReportController>().todaysVisitList.addAll(newStockList);
        Get.find<ReportController>().update();
      }
      print(
          'array length:${Get.find<ReportController>().todaysVisitList.length}');
      Get.find<ReportController>().loadMore(false);
    } catch (error) {
      print(error.toString());
    }
  }

  final formKey = GlobalKey<FormState>();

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
              Strings.todaysVisit,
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
          body: GetBuilder<ReportController>(
            init: ReportController(),
            initState: (_) {},
            builder: (controller) {
              return SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 65,
                                child: TextFormField(
                                  readOnly: true,
                                  onTap: () async {
                                    controller.fromDate =
                                        await controller.selectMonth(context);
                                    if (controller.fromDate.isNotEmpty) {
                                      controller.fromDateController.text =
                                          DateFormat('dd MMM yyyy').format(
                                              DateTime.tryParse(
                                                  controller.fromDate)!);
                                    }
                                  },
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter from data";
                                    }
                                    return null;
                                  },
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  controller: controller.fromDateController,
                                  decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      filled: true,
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedErrorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      contentPadding: const EdgeInsets.only(
                                          left: 15, top: 8, bottom: 8),
                                      label: Text(
                                        Strings.fromdate,
                                        style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 14),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      )),
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: SizedBox(
                                height: 65,
                                child: TextFormField(
                                  readOnly: true,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  onTap: () async {
                                    controller.toData =
                                        await controller.selectMonth(context);
                                    if (controller.toData.isNotEmpty) {
                                      controller.toDateController.text =
                                          DateFormat('dd MMM yyyy').format(
                                              DateTime.tryParse(
                                                  controller.toData)!);
                                    }
                                  },
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter to data";
                                    }
                                    return null;
                                  },
                                  controller: controller.toDateController,
                                  decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      filled: true,
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedErrorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      contentPadding: const EdgeInsets.only(
                                          left: 15, top: 10, bottom: 10),
                                      label: Text(
                                        Strings.todate,
                                        style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 14),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      )),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            alignment: Alignment.topRight,
                            margin: EdgeInsets.only(right: 10),
                            child: InkWell(
                              onTap: () async {
                                var data = await controller.downloadPdf(
                                    controller.todaysVisitList,
                                    title: <String>[
                                      'Date',
                                      'Route',
                                      'Primary Customers',
                                      'Secondary Customer',
                                      'Start Time',
                                      'End Time'
                                    ]);
                                if (data.isNotEmpty) {
                                  Get.to(() => PdfPreviewPage(
                                        title: "Todays Visit",
                                        dataList: data,
                                      ));
                                } else {
                                  showToast("Error creating pdf");
                                }
                              },
                              overlayColor:
                                  MaterialStateProperty.all(Colors.grey),
                              child: Container(
                                width: 155,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                      color: Color(0xff554625), width: 1),
                                ),
                                child: Center(
                                  child: Text(
                                    Strings.download,
                                    style: TextStyle(
                                        fontFamily: "Poppins-Regular",
                                        color: Color(0xff554625),
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            alignment: Alignment.topRight,
                            margin: EdgeInsets.only(right: 15),
                            child: GradientButton(
                                height: 35,
                                width: 120,
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    controller.todaysVisitList.clear();
                                    controller.itemCount = 10;
                                    controller.startCount = 0;
                                    controller.viewTodayVisit();
                                  }
                                },
                                borderRadius: BorderRadius.circular(80),
                                child: Text(Strings.view.toUpperCase(),
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.w600))),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      controller.isLoading.value
                          ? Expanded(
                              child: Center(
                              child: CircularProgressIndicator(),
                            ))
                          : Expanded(
                              child: SingleChildScrollView(
                                controller: scrollController,
                                child: controller.todaysVisitList.isEmpty
                                    ? Container(
                                        alignment: Alignment.center,
                                        margin: const EdgeInsets.all(15),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              alignment: Alignment.center,
                                              margin: const EdgeInsets.only(
                                                  bottom: 50,
                                                  left: 40,
                                                  right: 40),
                                              child: Image.asset(
                                                "lib/Assets/Images/nodata.png",
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.center,
                                              child: Column(
                                                children: const [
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
                                                  SizedBox(
                                                    height: 20,
                                                  ),
                                                  Text(
                                                    "There is no data to show",
                                                    style: TextStyle(
                                                        fontFamily:
                                                            'Poppins-Regular',
                                                        fontSize: 16,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.normal),
                                                  ),
                                                  SizedBox(
                                                    height: 3,
                                                  ),
                                                  Text(
                                                    "you right now.",
                                                    style: TextStyle(
                                                        fontFamily:
                                                            'Poppins-Regular',
                                                        fontSize: 16,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.normal),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ))
                                    : Column(
                                        children: [
                                          ListView.builder(
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              itemCount: controller
                                                  .todaysVisitList.length,
                                              shrinkWrap: true,
                                              itemBuilder: (context, index) {
                                                var todayVisit = controller
                                                    .todaysVisitList[index];
                                                return Column(
                                                  children: [
                                                    TodaysExpantionTileCustom(
                                                        // ignore: sort_child_properties_last
                                                        children: [
                                                          Container(
                                                            alignment: Alignment
                                                                .topLeft,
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
                                                                          left:
                                                                              10,
                                                                          right:
                                                                              10,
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
                                                                            Strings
                                                                                .primarycustomers,
                                                                            style: TextStyle(
                                                                                color: Colors.grey.shade600,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.normal,
                                                                                fontFamily: "Poppins-Regular")),
                                                                      ),
                                                                      Text(
                                                                          " : ",
                                                                          style: TextStyle(
                                                                              color: Colors.black,
                                                                              fontSize: 13,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontFamily: "Poppins-Regular")),
                                                                      SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Expanded(
                                                                        flex: 1,
                                                                        child: Text(
                                                                            todayVisit
                                                                                .customer,
                                                                            textAlign: TextAlign
                                                                                .start,
                                                                            style: TextStyle(
                                                                                color: Colors.black,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.bold,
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
                                                                          left:
                                                                              10,
                                                                          right:
                                                                              10,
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
                                                                            Strings
                                                                                .secondarycustomers,
                                                                            style: TextStyle(
                                                                                color: Colors.grey.shade600,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.normal,
                                                                                fontFamily: "Poppins-Regular")),
                                                                      ),
                                                                      Text(
                                                                          " : ",
                                                                          style: TextStyle(
                                                                              color: Colors.black,
                                                                              fontSize: 13,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontFamily: "Poppins-Regular")),
                                                                      SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Expanded(
                                                                        flex: 1,
                                                                        child: Text(
                                                                            todayVisit
                                                                                .endcustomer,
                                                                            textAlign: TextAlign
                                                                                .start,
                                                                            style: TextStyle(
                                                                                color: Colors.black,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.bold,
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
                                                                          left:
                                                                              10,
                                                                          right:
                                                                              10,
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
                                                                            "Start Time",
                                                                            style: TextStyle(
                                                                                color: Colors.grey.shade600,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.normal,
                                                                                fontFamily: "Poppins-Regular")),
                                                                      ),
                                                                      Text(
                                                                          " : ",
                                                                          style: TextStyle(
                                                                              color: Colors.black,
                                                                              fontSize: 13,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontFamily: "Poppins-Regular")),
                                                                      SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Expanded(
                                                                        flex: 1,
                                                                        child: Text(
                                                                            DateFormat('hh:mm a').format(todayVisit
                                                                                .starttime),
                                                                            textAlign: TextAlign
                                                                                .start,
                                                                            style: TextStyle(
                                                                                color: Colors.black,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.bold,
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
                                                                          left:
                                                                              10,
                                                                          right:
                                                                              10,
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
                                                                            "End Time",
                                                                            style: TextStyle(
                                                                                color: Colors.grey.shade600,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.normal,
                                                                                fontFamily: "Poppins-Regular")),
                                                                      ),
                                                                      Text(
                                                                          " : ",
                                                                          style: TextStyle(
                                                                              color: Colors.black,
                                                                              fontSize: 13,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontFamily: "Poppins-Regular")),
                                                                      SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Expanded(
                                                                        flex: 1,
                                                                        child: Text(
                                                                            DateFormat('hh:mm a').format(todayVisit
                                                                                .endtime),
                                                                            textAlign: TextAlign
                                                                                .start,
                                                                            style: TextStyle(
                                                                                color: Colors.black,
                                                                                fontSize: 13,
                                                                                fontWeight: FontWeight.bold,
                                                                                fontFamily: "Poppins-Regular")),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                        title: Column(
                                                          // crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            SizedBox(
                                                                height: 10),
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
                                                                    flex: 4,
                                                                    child: Text(
                                                                        Strings
                                                                            .date,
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
                                                                      width: 5),
                                                                  Expanded(
                                                                    flex: 3,
                                                                    child: Text(
                                                                        DateFormat('dd MMM yyyy').format(todayVisit
                                                                            .date),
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
                                                                height: 10),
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
                                                                    flex: 4,
                                                                    child: Text(
                                                                        Strings
                                                                            .route,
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
                                                                      width: 5),
                                                                  Expanded(
                                                                    flex: 3,
                                                                    child: Text(
                                                                        todayVisit
                                                                            .route,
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
                                                          ],
                                                        ))
                                                  ],
                                                );
                                              }),
                                          controller.loadMore.value
                                              ? const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                )
                                              : SizedBox()
                                        ],
                                      ),
                              ),
                            )
                    ],
                  ),
                ),
              );
            },
          )),
    );
  }
}
