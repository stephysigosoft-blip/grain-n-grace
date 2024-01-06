// ignore_for_file: sort_child_properties_last, prefer_const_constructors

import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/LeaveController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Model/LeaveReportModel.dart';
import 'package:grain_n_grace/Screens/Pdf%20Viewer/PdfViewer.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomExpantionTile.dart';
import '../Widgets/GradientButton.dart';

class Leave extends StatefulWidget {
  const Leave({Key? key}) : super(key: key);

  @override
  State<Leave> createState() => _LeaveState();
}

class _LeaveState extends State<Leave> {
  bool visible = true;
  String month_Controller = "01 Jan 2023";
  final formKey = GlobalKey<FormState>();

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
      Get.find<LeaveController>().itemCount =
          Get.find<LeaveController>().itemCount + 10;
      Get.find<LeaveController>().startCount =
          Get.find<LeaveController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<LeaveController>().loadMore(true);
      List<Message> data = await Get.find<LeaveController>().getLeave();
      List<Message> routeList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          routeList.add(e);
        }
        Get.find<LeaveController>().leavelist.addAll(routeList);
        Get.find<LeaveController>().update();
      }
      print('array length:${Get.find<LeaveController>().leavelist.length}');
      Get.find<LeaveController>().loadMore(false);
      Get.find<LeaveController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    ReportController reportController = Get.put(ReportController());
    TextEditingController fromDate = TextEditingController();
    TextEditingController todate = TextEditingController();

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
                  Strings.leaves,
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
              body: GetBuilder<LeaveController>(
                  init: LeaveController(),
                  initState: (_) {},
                  builder: (controller) {
                    return Obx(() => controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: colorPrimary,
                            ),
                          )
                        : Form(
                            key: formKey,
                            child: Container(
                              width: MediaQuery.of(context).size.width,
                              height: MediaQuery.of(context).size.height,
                              child: SingleChildScrollView(
                                controller: scrollController,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Container(
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 15),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: SizedBox(
                                              height: 65,
                                              child: TextFormField(
                                                readOnly: true,
                                                onTap: () async {
                                                  controller.fromDate =
                                                      await controller
                                                          .selectMonth(context);
                                                  if (controller
                                                      .fromDate.isNotEmpty) {
                                                    controller
                                                        .fromDateController
                                                        .text = DateFormat(
                                                            'yyyy-MM-dd')
                                                        .format(DateTime
                                                            .tryParse(controller
                                                                .fromDate)!);
                                                    fromDate.text = DateFormat(
                                                            'dd MMM yyyy')
                                                        .format(DateTime
                                                            .tryParse(controller
                                                                .fromDate)!);
                                                  }
                                                },
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return "Enter from data";
                                                  }
                                                  return null;
                                                },
                                                autovalidateMode:
                                                    AutovalidateMode
                                                        .onUserInteraction,
                                                controller: fromDate,
                                                decoration: InputDecoration(
                                                    fillColor: Colors.white,
                                                    filled: true,
                                                    border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                100),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey
                                                                .shade400)),
                                                    enabledBorder: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                100),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey
                                                                .shade400)),
                                                    focusedBorder: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                100),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey.shade400)),
                                                    focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide(color: Colors.grey.shade400)),
                                                    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide(color: Colors.grey.shade400)),
                                                    contentPadding: const EdgeInsets.only(left: 15, top: 8, bottom: 8),
                                                    label: Text(
                                                      Strings.fromdate,
                                                      style: TextStyle(
                                                          color: Colors
                                                              .grey.shade600,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontSize: 14),
                                                    ),
                                                    suffixIcon: Icon(
                                                      Icons
                                                          .calendar_today_outlined,
                                                      color:
                                                          Colors.grey.shade700,
                                                    )),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Expanded(
                                            child: SizedBox(
                                              height: 65,
                                              child: TextFormField(
                                                readOnly: true,
                                                autovalidateMode:
                                                    AutovalidateMode
                                                        .onUserInteraction,
                                                onTap: () async {
                                                  controller.toData =
                                                      await controller
                                                          .selectMonth(context);
                                                  if (controller
                                                      .toData.isNotEmpty) {
                                                    controller.toDateController
                                                        .text = DateFormat(
                                                            'yyyy-MM-dd')
                                                        .format(
                                                            DateTime.tryParse(
                                                                controller
                                                                    .toData)!);
                                                    todate.text = DateFormat(
                                                            'dd MMM yyyy')
                                                        .format(
                                                            DateTime.tryParse(
                                                                controller
                                                                    .toData)!);
                                                  }
                                                },
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return "Enter to data";
                                                  }
                                                  return null;
                                                },
                                                controller: todate,
                                                decoration: InputDecoration(
                                                    fillColor: Colors.white,
                                                    filled: true,
                                                    border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                100),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey
                                                                .shade400)),
                                                    enabledBorder: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                100),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey
                                                                .shade400)),
                                                    focusedBorder: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                100),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey.shade400)),
                                                    focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide(color: Colors.grey.shade400)),
                                                    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide(color: Colors.grey.shade400)),
                                                    contentPadding: const EdgeInsets.only(left: 15, top: 10, bottom: 10),
                                                    label: Text(
                                                      Strings.todate,
                                                      style: TextStyle(
                                                          color: Colors
                                                              .grey.shade600,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontSize: 14),
                                                    ),
                                                    suffixIcon: Icon(
                                                      Icons
                                                          .calendar_today_outlined,
                                                      color:
                                                          Colors.grey.shade700,
                                                    )),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: 8, left: 11, right: 11),
                                      child: SizedBox(
                                        height: 80,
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
                                          items: controller.leavetypelist,
                                          dropdownDecoratorProps:
                                              DropDownDecoratorProps(
                                            dropdownSearchDecoration:
                                                InputDecoration(
                                              fillColor: Colors.white,
                                              filled: true,
                                              border: OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                              focusedBorder: OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                              errorBorder: OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                      borderRadius:
                                                          const BorderRadius
                                                                  .all(
                                                              Radius.circular(
                                                                  80)),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade300)),
                                              enabledBorder: OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                              label: Text(
                                                "Leave Type",
                                                style: TextStyle(
                                                    color: colorPrimary
                                                        .withOpacity(0.5),
                                                    fontSize: 12,
                                                    fontFamily:
                                                        'Poppins-Regular',
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                          autoValidateMode: AutovalidateMode
                                              .onUserInteraction,
                                          validator: (value) {
                                            if (value == null) {
                                              return "Please select a Leave Type";
                                            }
                                            return null;
                                          },
                                          dropdownButtonProps:
                                              DropdownButtonProps(
                                            icon: Image.asset(
                                              'lib/Assets/Images/Vector.png',
                                              height: 14,
                                              width: 14,
                                              color: Colors.grey.shade900,
                                            ),
                                          ),
                                          onChanged: (Value) {
                                            controller.leavetype = Value!;
                                          },
                                          selectedItem:
                                              controller.leavetype.isEmpty
                                                  ? null
                                                  : controller.leavetype,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Container(
                                          alignment: Alignment.topRight,
                                          margin: EdgeInsets.only(right: 10),
                                          child: InkWell(
                                            onTap: () async {
                                              var data = await reportController
                                                  .downloadPdf(
                                                      controller.leavelist,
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
                                            overlayColor:
                                                MaterialStateProperty.all(
                                                    Colors.grey),
                                            child: Container(
                                              width: 155,
                                              height: 35,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                                border: Border.all(
                                                    color: Color(0xff554625),
                                                    width: 1),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  Strings.download,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color: Color(0xff554625),
                                                      fontWeight:
                                                          FontWeight.bold),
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
                                              onPressed: () async {
                                                if (formKey.currentState!
                                                    .validate()) {
                                                  controller.leavelist.clear();
                                                  controller.itemCount = 10;
                                                  controller.startCount = 0;
                                                  await controller.viewleaves();
                                                }
                                              },
                                              borderRadius:
                                                  BorderRadius.circular(80),
                                              child: Text(
                                                  Strings.view.toUpperCase(),
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 13,
                                                      fontFamily:
                                                          'Poppins-Regular',
                                                      fontWeight:
                                                          FontWeight.w600))),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    controller.leavelist.isEmpty
                                        ? NoDataWidget()
                                        : ListView.builder(
                                            itemCount:
                                                controller.leavelist.length,
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, i) {
                                              return ExpantionTileCustom(
                                                  children: [
                                                    Container(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      color: Colors.white,
                                                      padding: EdgeInsets.only(
                                                          bottom: 10, top: 10),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      Strings
                                                                          .employeename,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .leavelist[
                                                                              i]
                                                                          .employeeName,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      Strings
                                                                          .leavetype,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .leavelist[
                                                                              i]
                                                                          .leaveType,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      Strings
                                                                          .fromdate,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      DateFormat('dd/MM/yyyy').format(controller
                                                                          .leavelist[
                                                                              i]
                                                                          .fromDate),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      Strings
                                                                          .todate,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      DateFormat('dd/MM/yyyy').format(controller
                                                                          .leavelist[
                                                                              i]
                                                                          .toDate),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      Strings
                                                                          .status,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .leavelist[
                                                                              i]
                                                                          .status,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "Total leave days",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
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
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .leavelist[
                                                                              i]
                                                                          .totalLeaveDays
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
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
                                                              child: Text(Strings.series,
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
                                                                      .leavelist[
                                                                          i]
                                                                      .name,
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
                                                                  Strings
                                                                      .employeeid,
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
                                                                      .leavelist[
                                                                          i]
                                                                      .employeeId,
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
                                          ),
                                    controller.loadMore.value
                                        ? const Center(
                                            child: CircularProgressIndicator(),
                                          )
                                        : SizedBox()
                                  ],
                                ),
                              ),
                            ),
                          ));
                  }),
            ));
  }
}
