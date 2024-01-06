// ignore_for_file: prefer_const_constructors

import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/ChefController.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Model/ViewProductDemoFeedbackModel.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/ProductDemo/CustomFeedbackList.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/SecondaryCustomerController.dart';
import '../../Resource/Strings.dart';
import '../Notifications/NotificationsListing.dart';

class ViewProductDemoFeedBack extends StatefulWidget {
  const ViewProductDemoFeedBack({Key? key}) : super(key: key);

  @override
  State<ViewProductDemoFeedBack> createState() =>
      _ViewProductDemoFeedBackState();
}

class _ViewProductDemoFeedBackState extends State<ViewProductDemoFeedBack> {
  bool visible = true;
  String month_Controller = "01 Jan 2023";
  bool loading = true;
  final formKey = GlobalKey<FormState>();

  String month = '';

  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<ChefController>().itemCount =
          Get.find<ChefController>().itemCount + 10;
      Get.find<ChefController>().startCount =
          Get.find<ChefController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ChefController>().loadMore(true);
      List<Message> data = await Get.find<ChefController>().Viewdemofeedback();
      List<Message> routeList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          routeList.add(e);
        }
        Get.find<ChefController>()
            .viewproductdemofeedbacklist
            .addAll(routeList);
        Get.find<ChefController>().update();
      }
      print(
          'array length:${Get.find<ChefController>().viewproductdemofeedbacklist.length}');
      Get.find<ChefController>().loadMore(false);
      Get.find<ChefController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
        builder: (context, orientation, deviceType) => Scaffold(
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
                title: const Text(
                  Strings.viewProductDemofeedback,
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
                      margin: const EdgeInsets.only(right: 15),
                      child: Image.asset(
                        'lib/Assets/Images/bell.png',
                        width: 25,
                        height: 25,
                      ),
                    ),
                  )
                ],
              ),
              body: GetBuilder<ChefController>(
                  init: ChefController(),
                  didChangeDependencies: (state) async {
                    await Get.put(HelperContrller()).getDistributors().then(
                        (value) =>
                            state.controller?.distributorList.addAll(value));
                  },
                  initState: (_) {},
                  builder: (controller) {
                    return controller.isLoading.value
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
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 20,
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
                                                        .selectMonths(context);
                                                if (controller
                                                    .fromDate.isNotEmpty) {
                                                  controller.feedbackfromdate
                                                      .text = DateFormat(
                                                          'yyyy-MM-dd')
                                                      .format(DateTime.tryParse(
                                                          controller
                                                              .fromDate)!);
                                                  if (controller
                                                          .feedbackfromdate
                                                          .text
                                                          .isNotEmpty &&
                                                      controller.distributorName
                                                          .isNotEmpty) {
                                                    controller
                                                        .Viewdemofeedback();
                                                  }
                                                }
                                              },
                                              validator: (value) {
                                                if (value!.isEmpty) {
                                                  return "Enter from  data";
                                                }
                                                return null;
                                              },
                                              autovalidateMode: AutovalidateMode
                                                  .onUserInteraction,
                                              controller:
                                                  controller.feedbackfromdate,
                                              decoration: InputDecoration(
                                                  fillColor: Colors.white,
                                                  filled: true,
                                                  border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(
                                                          100),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade400)),
                                                  enabledBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(
                                                          100),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade400)),
                                                  focusedBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(
                                                          100),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade400)),
                                                  focusedErrorBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(100),
                                                      borderSide: BorderSide(color: Colors.grey.shade400)),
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
                                                    color: Colors.grey.shade700,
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
                                              autovalidateMode: AutovalidateMode
                                                  .onUserInteraction,
                                              onTap: () async {
                                                controller.toDate =
                                                    await controller
                                                        .selectMonths(context);
                                                if (controller
                                                    .toDate.isNotEmpty) {
                                                  controller.feedbacktodate
                                                      .text = DateFormat(
                                                          'yyyy-MM-dd')
                                                      .format(DateTime.tryParse(
                                                          controller.toDate)!);
                                                  if (controller.feedbacktodate
                                                          .text.isNotEmpty &&
                                                      controller.distributorName
                                                          .isNotEmpty) {
                                                    controller
                                                        .Viewdemofeedback();
                                                  }
                                                }
                                              },
                                              validator: (value) {
                                                if (value!.isEmpty) {
                                                  return "Enter to data";
                                                }
                                                return null;
                                              },
                                              controller:
                                                  controller.feedbacktodate,
                                              decoration: InputDecoration(
                                                  fillColor: Colors.white,
                                                  filled: true,
                                                  border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(
                                                          100),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade400)),
                                                  enabledBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(
                                                          100),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade400)),
                                                  focusedBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(
                                                          100),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade400)),
                                                  focusedErrorBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(100),
                                                      borderSide: BorderSide(color: Colors.grey.shade400)),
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
                                                    color: Colors.grey.shade700,
                                                  )),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15),
                                    height: 65,
                                    child: DropdownSearch<String>(
                                      popupProps: PopupProps.menu(
                                        showSelectedItems: false,
                                        showSearchBox: true,
                                        searchDelay:
                                            Duration(microseconds: 500),
                                      ),
                                      items: controller.distributorList,
                                      dropdownDecoratorProps:
                                          DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                                fillColor: Colors.white,
                                                filled: true,
                                                border: OutlineInputBorder(
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade300)),
                                                focusedBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade300)),
                                                errorBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors.grey.shade300)),
                                                focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                hintText: Strings.distributor_name,
                                                label: RichText(
                                                    text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.distributor_name, children: [
                                                  TextSpan(
                                                      text: '*',
                                                      style: const TextStyle(
                                                          color: Colors.red)),
                                                ])),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                      ),
                                      autoValidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      dropdownButtonProps: DropdownButtonProps(
                                        icon: Image.asset(
                                          'lib/Assets/Images/upanddownarrow.png',
                                          height: 14,
                                          width: 14,
                                          color: Colors.grey.shade900,
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null) {
                                          return "Enter distributor name";
                                        }
                                        return null;
                                      },
                                      onChanged: (value) {
                                        controller.distributorName =
                                            value ?? "";
                                        if (formKey.currentState!.validate()) {
                                          controller.Viewdemofeedback();
                                        }
                                      },
                                      selectedItem:
                                          controller.distributorName.isEmpty
                                              ? null
                                              : controller.distributorName,
                                    ),
                                  ),
                                  Expanded(
                                    child: SingleChildScrollView(
                                      child:
                                          controller.viewproductdemofeedbacklist
                                                  .isEmpty
                                              ? NoDataWidget()
                                              : ListView.builder(
                                                  controller: scrollController,
                                                  itemBuilder: (context,
                                                          index) =>
                                                      FeedBackExpantionTileCustom(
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
                                                                        .date,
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
                                                                flex: 1,
                                                                child: Text(
                                                                    DateFormat("dd MMM yyyy").format(controller
                                                                        .viewproductdemofeedbacklist[
                                                                            index]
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
                                                                        .itemName,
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
                                                                flex: 1,
                                                                child: Text(
                                                                    controller
                                                                        .viewproductdemofeedbacklist[
                                                                            index]
                                                                        .itemName,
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
                                                                  flex: 1,
                                                                  child:
                                                                      Container(
                                                                    margin: EdgeInsets.only(
                                                                        right:
                                                                            35),
                                                                    padding: EdgeInsets.only(
                                                                        top: 5,
                                                                        bottom:
                                                                            5),
                                                                    decoration: BoxDecoration(
                                                                        // border: Border.all(
                                                                        color: controller.viewproductdemofeedbacklist[index].status == "Approved" ? lightgreen : const Color.fromARGB(255, 215, 88, 79),
                                                                        // ),
                                                                        borderRadius: BorderRadius.all(Radius.circular(20))),
                                                                    child: Text(
                                                                        controller
                                                                            .viewproductdemofeedbacklist[
                                                                                index]
                                                                            .status
                                                                            .toUpperCase(),
                                                                        textAlign:
                                                                            TextAlign
                                                                                .center,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  )),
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
                                                                flex: 1,
                                                                child: Text(
                                                                    Strings
                                                                        .feedback,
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
                                                                flex: 1,
                                                                child: Text(
                                                                    controller
                                                                        .viewproductdemofeedbacklist[
                                                                            index]
                                                                        .feedback,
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
                                                      ],
                                                          title: Container(
                                                              child: Column(
                                                            // crossAxisAlignment: CrossAxisAlignment.start,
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
                                                                      flex: 4,
                                                                      child: Text(
                                                                          Strings
                                                                              .primarycustomers,
                                                                          style: TextStyle(
                                                                              color: Colors.grey.shade600,
                                                                              fontSize: 13,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontFamily: "Poppins-Regular")),
                                                                    ),
                                                                    Text(" : ",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                    SizedBox(
                                                                      width: 5,
                                                                    ),
                                                                    Expanded(
                                                                      flex: 3,
                                                                      child: Text(
                                                                          controller
                                                                              .viewproductdemofeedbacklist[
                                                                                  index]
                                                                              .primaryCustomerName,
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
                                                                height: 10,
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
                                                                      flex: 4,
                                                                      child: Text(
                                                                          Strings
                                                                              .secondarycustomers,
                                                                          style: TextStyle(
                                                                              color: Colors.grey.shade600,
                                                                              fontSize: 13,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontFamily: "Poppins-Regular")),
                                                                    ),
                                                                    Text(" : ",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                    SizedBox(
                                                                      width: 5,
                                                                    ),
                                                                    Expanded(
                                                                      flex: 3,
                                                                      child: Text(
                                                                          controller
                                                                              .viewproductdemofeedbacklist[
                                                                                  index]
                                                                              .nameOfEndcustomer,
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

                                                              // MySeparator(
                                                              //   color: lineColor,
                                                              //   height: 1,
                                                              // ),
                                                            ],
                                                          ))),
                                                  itemCount: controller
                                                      .viewproductdemofeedbacklist
                                                      .length,
                                                  shrinkWrap: true,
                                                  physics:
                                                      NeverScrollableScrollPhysics(),
                                                ),
                                    ),
                                  ),
                                  controller.loadMore.value
                                      ? const Center(
                                          child: CircularProgressIndicator(),
                                        )
                                      : SizedBox()
                                ],
                              ),
                            ),
                          );
                  }),
            ));
  }
}
