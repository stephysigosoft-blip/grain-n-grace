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
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/ProductDemo/CustomFeedbackList.dart';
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
  ChefController datacontroller = Get.put(ChefController());

  String month = '';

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
              body: GetBuilder<SecondaryCustomerController>(
                  init: SecondaryCustomerController(null),
                  initState: (_) {},
                  builder: (controller) {
                    return controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: colorPrimary,
                            ),
                          )
                        : Container(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                          height: 65,
                                          child: TextFormField(
                                            readOnly: true,
                                            onTap: () async {
                                              datacontroller.fromDate =
                                                  await datacontroller
                                                      .selectMonths(context);
                                              if (datacontroller
                                                  .fromDate.isNotEmpty) {
                                                datacontroller.feedbackfromdate
                                                    .text = DateFormat(
                                                        'yyyy-MM-dd')
                                                    .format(DateTime.tryParse(
                                                        datacontroller
                                                            .fromDate)!);
                                              }
                                            },
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return "Enter from data";
                                              }
                                              return null;
                                            },
                                            autovalidateMode: AutovalidateMode
                                                .onUserInteraction,
                                            controller:
                                                datacontroller.feedbackfromdate,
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
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade400)),
                                                focusedBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade400)),
                                                focusedErrorBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(100),
                                                    borderSide: BorderSide(color: Colors.grey.shade400)),
                                                errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide(color: Colors.grey.shade400)),
                                                contentPadding: const EdgeInsets.only(left: 15, top: 8, bottom: 8),
                                                label: Text(
                                                  Strings.fromdate,
                                                  style: TextStyle(
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontFamily:
                                                          'Poppins-Regular',
                                                      fontSize: 14),
                                                ),
                                                suffixIcon: Icon(
                                                  Icons.calendar_today_outlined,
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
                                              datacontroller.toDate =
                                                  await datacontroller
                                                      .selectMonths(context);
                                              if (datacontroller
                                                  .toDate.isNotEmpty) {
                                                datacontroller
                                                        .feedbacktodate.text =
                                                    DateFormat('yyyy-MM-dd')
                                                        .format(
                                                            DateTime.tryParse(
                                                                datacontroller
                                                                    .toDate)!);
                                              }
                                            },
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return "Enter to data";
                                              }
                                              return null;
                                            },
                                            controller:
                                                datacontroller.feedbacktodate,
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
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade400)),
                                                focusedBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade400)),
                                                focusedErrorBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(100),
                                                    borderSide: BorderSide(color: Colors.grey.shade400)),
                                                errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide(color: Colors.grey.shade400)),
                                                contentPadding: const EdgeInsets.only(left: 15, top: 10, bottom: 10),
                                                label: Text(
                                                  Strings.todate,
                                                  style: TextStyle(
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontFamily:
                                                          'Poppins-Regular',
                                                      fontSize: 14),
                                                ),
                                                suffixIcon: Icon(
                                                  Icons.calendar_today_outlined,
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
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  height: 65,
                                  child: DropdownSearch<Customer>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: false,
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (Customer customer) =>
                                        customer.customerName,
                                    items: controller.customerIdAndName,
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        fillColor: Colors.white,
                                        filled: true,
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        errorBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        label: Text(
                                          Strings.distributor_name,
                                          style: TextStyle(
                                              color:
                                                  colorPrimary.withOpacity(0.5),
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
                                    onChanged: (Customer? value) {
                                      controller.customer = value!.customerId;

                                      print(controller.customer);
                                    },
                                    selectedItem: controller.customers,
                                  ),
                                ),
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: ListView.builder(
                                      itemBuilder: (context, index) =>
                                          FeedBackExpantionTileCustom(
                                              // ignore: sort_child_properties_last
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
                                                    child: Text(Strings.date,
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                      flex: 1,
                                                      child: Container(
                                                        margin: EdgeInsets.only(
                                                            right: 35),
                                                        padding:
                                                            EdgeInsets.only(
                                                                top: 5,
                                                                bottom: 5),
                                                        decoration:
                                                            BoxDecoration(
                                                                // border: Border.all(
                                                                color:
                                                                    lightgreen,
                                                                // ),
                                                                borderRadius: BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            20))),
                                                        child: Text(
                                                            Strings.approved
                                                                .toUpperCase(),
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontFamily:
                                                                    "Poppins-Regular")),
                                                      )),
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
                                                        Strings.itemName,
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("Item",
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
                                                    child: Text(Strings.status,
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("status",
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
                                                        Strings.feedback,
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("feedback",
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
                                          ],
                                              title: Container(
                                                  child: Column(
                                                // crossAxisAlignment: CrossAxisAlignment.start,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 4,
                                                          child: Text(
                                                              Strings
                                                                  .primarycustomers,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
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
                                                                color: Colors
                                                                    .black,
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
                                                          flex: 3,
                                                          child: Text(
                                                              "Customer A",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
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
                                                    height: 10,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 4,
                                                          child: Text(
                                                              Strings
                                                                  .secondarycustomers,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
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
                                                                color: Colors
                                                                    .black,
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
                                                          flex: 3,
                                                          child: Text(
                                                              "Customer B",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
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

                                                  // MySeparator(
                                                  //   color: lineColor,
                                                  //   height: 1,
                                                  // ),
                                                ],
                                              ))),
                                      itemCount: 18,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                  }),
            ));
  }
}
