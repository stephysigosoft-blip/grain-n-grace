// ignore_for_file: prefer_const_constructors

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:grain_n_grace/Controllers/ForecastController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Screens/Pdf%20Viewer/PdfViewer.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Model/LeaveReportModel.dart';
import '../../Resource/colors.dart';

import '../Customer/CustomerExpansionTileCustom.dart';
import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';

class ItemWiseForecast extends StatefulWidget {
  const ItemWiseForecast({Key? key}) : super(key: key);

  @override
  State<ItemWiseForecast> createState() => _ItemWiseForecastState();
}

class _ItemWiseForecastState extends State<ItemWiseForecast> {
      ReportController reportController = Get.put(ReportController());

  List<Person> persons = [];
  bool visible = true;
  DateTime? month_Controller = DateTime.now();
  bool loading = true;

  DateTime? month;

  ForecastController controller = Get.put(ForecastController());

  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);

    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      print('called');
      // limit = 10;
      Get.find<ForecastController>().itemCount =
          Get.find<ForecastController>().itemCount + 10;
      Get.find<ForecastController>().startCount =
          Get.find<ForecastController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ForecastController>().loadMore(true);
      // change message to your model
      List<Message> data = await Get.find<ForecastController>().getItemforcast();
      List<Message> routeList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          routeList.add(e);
        }
        Get.find<ForecastController>().forcastlist.addAll(routeList);
        Get.find<ForecastController>().update();
      }
      print(
          'array length:${Get.find<ForecastController>().forcastlist.length}');
      Get.find<ForecastController>().loadMore(false);
    } catch (error) {
      print(error.toString());
    }
  }

  Future<void> _selectDateRange(BuildContext context) async {
    await showMonthPicker(
      context: context,
      initialDate: DateTime.now(),
    ).then((date) {
      if (date != null) {
        setState(() {
          month = date;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
          backgroundColor: bgGray,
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
              Strings.itemwiseforcast,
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
          body: GetBuilder<ForecastController>(
            init: ForecastController(),
            initState: (_) {},
            builder: (controller) {
              return Container(
                      color: bgGray,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          InkWell(
                            onTap: () {
                              _selectDateRange(context);
                            },
                            child: Container(
                              margin: EdgeInsets.all(15),
                              width: double.infinity,
                              height: 45,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: Colors.grey.shade400)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 15),
                                        child: Text(
                                          Strings.month,
                                          style: TextStyle(
                                              color: Colors.grey.shade600,
                                              fontFamily: 'Poppins-Regular',
                                              fontSize: 12),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 15),
                                        child: Text(
                                          month == null
                                              ? DateFormat("MMMM yyyy")
                                                  .format(month_Controller!)
                                              : DateFormat("MMMM yyyy").format(month!),
                                          style: TextStyle(
                                              fontFamily: 'Poppins-Regular',
                                              fontSize: 13,
                                              color: Colors.grey.shade800,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                      onPressed: () async {
                                        _selectDateRange(context);
                                      },
                                      icon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      ))
                                ],
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                alignment: Alignment.topRight,
                                margin: EdgeInsets.only(right: 10),
                                child: InkWell(
                                  onTap: () async{

                                      var data = await reportController
                                                  .downloadPdf(
                                                      controller.forcastlist,
                                                      title: <String>[
                                                    'Series',
                                                    'Employee ID',
                                                    'Employee Name',
                                                    'Leave Type',
                                                    'From Date',
                                                    'To Date',
                                                    'Status',
                                                    'Total leave days',
                                                  ]);
                                              if (data.isNotEmpty) {
                                                Get.to(() => PdfPreviewPage(
                                                      title: "Leaves",
                                                      dataList: data,
                                                    ));
                                              } else {
                                                showToast(Strings.pdferror);
                                              }
                                            
                                  },
                                  overlayColor: MaterialStateProperty.all(Colors.grey),
                                  child: Container(
                                    width: 175,
                                    height: 45,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border:
                                          Border.all(color: Color(0xff554625), width: 2),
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
                          height: 45,
                          width: 130,
                          onPressed: () {
                           controller.getItemforcast();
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
                Expanded(
                  child: SingleChildScrollView(
                    child: persons.length == 0
                        ? Container(
                            color: Colors.white,
                            alignment: Alignment.center,
                            margin: const EdgeInsets.only(
                                left: 15, right: 15, top: 100),
                            child: SafeArea(
                                child: Stack(
                              children: <Widget>[
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      margin: const EdgeInsets.only(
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
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Poppins-Regular',
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          Text(
                                            "There is no data to show",
                                            style: TextStyle(
                                                fontFamily: 'Poppins-Regular',
                                                fontSize: 16,
                                                color: Colors.black,
                                                fontWeight: FontWeight.normal),
                                          ),
                                          const SizedBox(
                                            height: 3,
                                          ),
                                          Text(
                                            "you right now.",
                                            style: TextStyle(
                                                fontFamily: 'Poppins-Regular',
                                                fontSize: 16,
                                                color: Colors.black,
                                                fontWeight: FontWeight.normal),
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
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context, int index) {
                                  // List<Images> prescriptions =
                                  //     previousPrescriptionsList[index].images;
                                  // if (persons[index].id == "") {
                                  //   visible = false;
                                  // } else {
                                  //   visible = true;
                                  // }
                                  final DateFormat formatter =
                                      DateFormat('dd MMM yyy');
                                  // final String bookingDateFormated =
                                  // formatter.format(previousPrescriptionsList[index].createdAt);
                                  return CustomerExpansionTileCustom(
                                      headerBackgroundColor: Colors.white,
                                      iconColor: Colors.black,
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          color: Colors.white,
                                          padding: EdgeInsets.only(
                                              bottom: 10, top: 10),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(Strings.state,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text("State",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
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
                                                height: 15,
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                          Strings.itemCode,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text("1234",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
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
                                                height: 15,
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                          Strings.item_name,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text("Item name A",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                          Strings
                                                              .forecastquantity,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text("Quantity",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                          Strings
                                                              .achievedquantity,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text("Quantity",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                          Strings.variance,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text("Variance",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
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
                                                height: 15,
                                              ),
                                              MySeparator(
                                                color: lineColor,
                                                height: 1,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                      title: Container(
                                          child: Column(
                                        // crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Container(
                                            padding: EdgeInsets.only(
                                                left: 10, right: 10, bottom: 0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  flex: 4,
                                                  child: Text(
                                                      Strings.salesperson,
                                                      style: TextStyle(
                                                          color: Colors
                                                              .grey.shade600,
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                ),
                                                Text(" : ",
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily:
                                                            "Poppins-Regular")),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: Text("Sales Person A",
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.bold,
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
                                            padding: EdgeInsets.only(
                                                left: 10, right: 10, bottom: 0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  flex: 4,
                                                  child: Text(Strings.reportto,
                                                      style: TextStyle(
                                                          color: Colors
                                                              .grey.shade600,
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                ),
                                                Text(" : ",
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily:
                                                            "Poppins-Regular")),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: Text(
                                                      "Oauris non tortor",
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.bold,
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
                                itemCount: persons.length,
                              ),
                            ],
                          ),
                  ),
                )
              ],
            ),
              );
            }
          
          ));
    });
  }
}
