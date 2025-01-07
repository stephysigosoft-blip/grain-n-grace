    import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Configs/ApiConfigs.dart';
import '../../Controllers/HelperController.dart';
import '../../Controllers/SecondaryCustomerListingController.dart';
import '../../Model/ViewSecondaryCustomerModel.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import 'EditSecondaryCustomer.dart';

class SecondaryCustomersListing extends StatefulWidget {
  const SecondaryCustomersListing({Key? key}) : super(key: key);

  @override
  State<SecondaryCustomersListing> createState() =>
      _SecondaryCustomersListingState();
}

class _SecondaryCustomersListingState extends State<SecondaryCustomersListing> {
  ScrollController scrollController = ScrollController();
  Customer? customer;
  @override
  void dispose() {
    // scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<SecondaryCustomerListingController>().itemCount =
          Get.find<SecondaryCustomerListingController>().itemCount + 10;
      Get.find<SecondaryCustomerListingController>().startCount =
          Get.find<SecondaryCustomerListingController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<SecondaryCustomerListingController>().loadMore(true);
      List<Message1> data = await Get.find<SecondaryCustomerListingController>()
          .viewSecondaryCustomersAPICall();
      if (data.isNotEmpty) {
        Get.find<SecondaryCustomerListingController>()
            .customerList
            .addAll(data);
        Get.find<SecondaryCustomerListingController>().update();
      }
      print(
          'array length:${Get.find<SecondaryCustomerListingController>().customerList.length}');
      Get.find<SecondaryCustomerListingController>().loadMore(false);
      Get.find<SecondaryCustomerListingController>().update();
    } catch (error) {
      print(error.toString());
    }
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
              Strings.secondarycustomers,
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
          body: Container(
              color: bgGray,
              child: GetBuilder<SecondaryCustomerListingController>(
                  init: SecondaryCustomerListingController(),
                  initState: (_) {},
                  didChangeDependencies: (state) async {
                    await Get.put(HelperContrller()).fetchEmployee().then(
                          (value) {
                        List<String> employeeNames = value
                            .map((employee) => employee['employeeName'] as String)
                            .toList();
                        state.controller?.employeeList.addAll(employeeNames);
                      },
                    );
                    // await Get.put(HelperContrller()).fetchEmployee().then(
                    //         (value) => state.controller?.employeeList.addAll(value));
                  },
                  builder: (controller) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: 25,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          height: 65,
                          child: DropdownSearch<String>(
                            popupProps: PopupProps.menu(
                              showSelectedItems: false,
                              showSearchBox: true,
                            ),
                            items: controller.employeeList,
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                border: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                errorBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                label: Text(
                                  Strings.employee,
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
                            onChanged: (value)async {
                              String selectedEmployeeName = value!;
                              var employeeDetails=  await Get.put(HelperContrller()).fetchEmployee();
                              var selectedEmployee = employeeDetails.firstWhere(
                                    (employee) => employee['employeeName'] == selectedEmployeeName,
                              );
                              var selectedUserId = selectedEmployee['userId'];
                              print('Selected Employee: $selectedEmployeeName, User ID: $selectedUserId');
                              controller.customerId=selectedUserId.toString();
                              controller.customerList.clear();
                              controller.itemCount = 10;
                              controller.startCount = 0;
                              controller.viewSecondaryCustomers();
                            },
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
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                border: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                errorBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(80)),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                label: Text(
                                  Strings.distributor_name,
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
                            onChanged: (Customer? value) {
                              controller.customer = value!.customerId;
                              customer = value;
                              controller.customers = value;
                              controller.distibutor_name = value.customerName;
                              controller.customerList.clear();
                              controller.viewSecondaryCustomers();
                              print(controller.customer);
                            },
                            // selectedItem: controller.customers,
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        // Container(
                        //   padding: EdgeInsets.symmetric(horizontal: 15),
                        //   height: 65,
                        //   child: DropdownSearch<Customer>(
                        //     popupProps: PopupProps.menu(
                        //       showSelectedItems: false,
                        //       showSearchBox: true,
                        //     ),
                        //     itemAsString: (Customer customer) =>
                        //         customer.customerName,
                        //     items: controller.customerIdAndName,
                        //     dropdownDecoratorProps: DropDownDecoratorProps(
                        //       dropdownSearchDecoration: InputDecoration(
                        //         fillColor: Colors.white,
                        //         filled: true,
                        //         border: OutlineInputBorder(
                        //             borderRadius: const BorderRadius.all(
                        //                 Radius.circular(80)),
                        //             borderSide: BorderSide(
                        //                 color: Colors.grey.shade300)),
                        //         focusedBorder: OutlineInputBorder(
                        //             borderRadius: const BorderRadius.all(
                        //                 Radius.circular(80)),
                        //             borderSide: BorderSide(
                        //                 color: Colors.grey.shade300)),
                        //         errorBorder: OutlineInputBorder(
                        //             borderRadius: const BorderRadius.all(
                        //                 Radius.circular(80)),
                        //             borderSide: BorderSide(
                        //                 color: Colors.grey.shade300)),
                        //         focusedErrorBorder: OutlineInputBorder(
                        //             borderRadius: const BorderRadius.all(
                        //                 Radius.circular(80)),
                        //             borderSide: BorderSide(
                        //                 color: Colors.grey.shade300)),
                        //         enabledBorder: OutlineInputBorder(
                        //             borderRadius: const BorderRadius.all(
                        //                 Radius.circular(80)),
                        //             borderSide: BorderSide(
                        //                 color: Colors.grey.shade300)),
                        //         label: Text(
                        //           Strings.territory,
                        //           style: TextStyle(
                        //               color: colorPrimary.withOpacity(0.5),
                        //               fontSize: 12,
                        //               fontFamily: 'Poppins-Regular',
                        //               fontWeight: FontWeight.bold),
                        //         ),
                        //       ),
                        //     ),
                        //     dropdownButtonProps: DropdownButtonProps(
                        //       icon: Image.asset(
                        //         'lib/Assets/Images/upanddownarrow.png',
                        //         height: 14,
                        //         width: 14,
                        //         color: Colors.grey.shade900,
                        //       ),
                        //     ),
                        //     onChanged: (Customer? value) {
                        //       controller.customer = value!.customerId;
                        //       customer = value;
                        //       controller.customers = value;
                        //       controller.distibutor_name = value.customerName;
                        //       controller.customerList.clear();
                        //       controller.viewSecondaryCustomers();
                        //       print(controller.customer);
                        //     },
                        //     selectedItem: controller.customers,
                        //   ),
                        // ),
                        // Container(
                        //   width: double.infinity,
                        //   height: 65,
                        //   margin:
                        //       EdgeInsets.only(top: 2.h, left: 15, right: 15),
                        //   padding: EdgeInsets.only(
                        //     left: 15,
                        //     right: 15,
                        //   ),
                        //   // margin: EdgeInsets.only(bottom:
                        //   // 10),
                        //   decoration: BoxDecoration(
                        //       color: Colors.white,
                        //       borderRadius:
                        //           BorderRadius.all(Radius.circular(80)),
                        //       border: Border.all(color: Colors.grey.shade300)),
                        //   child: DropdownSearch<String>(
                        //     popupProps: PopupProps.menu(
                        //       showSelectedItems: true,
                        //       showSearchBox: true,
                        //       // textStyle: TextStyle(
                        //       //     color: colorPrimary.withOpacity(0.5),
                        //       //     fontSize: 12,
                        //       //     fontFamily: 'Poppins-Regular',
                        //       //     fontWeight: FontWeight.bold),
                        //     ),
                        //     items: controller.distributorsData,
                        //     dropdownDecoratorProps: DropDownDecoratorProps(
                        //       dropdownSearchDecoration: InputDecoration(
                        //         border: InputBorder.none,
                        //         label: Text(
                        //           Strings.distributor_name,
                        //           style: TextStyle(
                        //               color: colorPrimary.withOpacity(0.5),
                        //               fontSize: 12,
                        //               fontFamily: 'Poppins-Regular',
                        //               fontWeight: FontWeight.bold),
                        //         ),
                        //       ),
                        //     ),
                        //     dropdownButtonProps: DropdownButtonProps(
                        //       icon: Image.asset(
                        //         'lib/Assets/Images/upanddownarrow.png',
                        //         height: 14,
                        //         width: 14,
                        //         color: Colors.grey.shade900,
                        //       ),
                        //     ),
                        //     onChanged: (value) {
                        //       controller.distibutor_name = value!;
                        //
                        //       controller.customerList.clear();
                        //       controller.itemCount = 10;
                        //       controller.startCount = 0;
                        //       controller.viewSecondaryCustomers();
                        //     },
                        //     selectedItem: controller.distributorsData.isNotEmpty
                        //         ? controller.distributorsData.first
                        //         : "",
                        //   ),
                        // ),
                        Obx(() => controller.isLoading1.value
                            ? const Expanded(
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            : Expanded(
                                child: SingleChildScrollView(
                                  controller: scrollController,
                                  child: controller.customerList.length == 0
                                      ? Container(
                                          // color: Colors.white,
                                          alignment: Alignment.center,
                                          margin: const EdgeInsets.only(
                                              left: 15, right: 15, top: 100),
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
                                                          "No Result Found",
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
                                                          "There is no result to show",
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
                                                final DateFormat formatter =
                                                    DateFormat('dd MMM yyy');
                                                // final String bookingDateFormated =
                                                // formatter.format(previousPrescriptionsList[index].createdAt);
                                                return ExpansionTileCustom(
                                                    editClick: () {
                                                      Get.to(EditSecondaryCustomer(
                                                              data: controller
                                                                      .customerList[
                                                                  i]))
                                                          ?.then((value) =>
                                                              controller
                                                                  .viewSecondaryCustomers());
                                                    },
                                                    headerBackgroundColor:
                                                        Colors.white,
                                                    iconColor: Colors.black,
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
                                                                        Strings
                                                                            .shop_address,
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
                                                                            .shopAddress
                                                                            .toString(),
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
                                                                        Strings
                                                                            .mobile,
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
                                                                        controller.customerList[i].mobileNo.toString() ==
                                                                                "null"
                                                                            ? ""
                                                                            : controller.customerList[i].mobileNo
                                                                                .toString(),
                                                                        textAlign:
                                                                            TextAlign
                                                                                .start,
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colors.black,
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
                                                            // Container(
                                                            //   padding: EdgeInsets
                                                            //       .only(
                                                            //           left: 10,
                                                            //           right: 10,
                                                            //           bottom:
                                                            //               0),
                                                            //   child: Row(
                                                            //     mainAxisAlignment:
                                                            //         MainAxisAlignment
                                                            //             .spaceBetween,
                                                            //     crossAxisAlignment:
                                                            //         CrossAxisAlignment
                                                            //             .start,
                                                            //     children: [
                                                            //       Expanded(
                                                            //         flex: 1,
                                                            //         child: Text(
                                                            //             Strings
                                                            //                 .location,
                                                            //             style: TextStyle(
                                                            //                 color: Colors
                                                            //                     .grey.shade600,
                                                            //                 fontSize:
                                                            //                     13,
                                                            //                 fontWeight:
                                                            //                     FontWeight.normal,
                                                            //                 fontFamily: "Poppins-Regular")),
                                                            //       ),
                                                            //       Text(" : ",
                                                            //           style: TextStyle(
                                                            //               color: Colors
                                                            //                   .black,
                                                            //               fontSize:
                                                            //                   13,
                                                            //               fontWeight: FontWeight
                                                            //                   .normal,
                                                            //               fontFamily:
                                                            //                   "Poppins-Regular")),
                                                            //       SizedBox(
                                                            //         width: 5,
                                                            //       ),
                                                            //       Expanded(
                                                            //         flex: 1,
                                                            //         child: Text(
                                                            //             controller
                                                            //                 .customerList[i]
                                                            //                 .shopAddress.toString(),
                                                            //             textAlign:
                                                            //                 TextAlign
                                                            //                     .start,
                                                            //             style: TextStyle(
                                                            //                 color: Colors
                                                            //                     .black,
                                                            //                 fontSize:
                                                            //                     13,
                                                            //                 fontWeight:
                                                            //                     FontWeight.bold,
                                                            //                 fontFamily: "Poppins-Regular")),
                                                            //       ),
                                                            //     ],
                                                            //   ),
                                                            // ),
                                                            // SizedBox(
                                                            //   height: 15,
                                                            // ),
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
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Text(
                                                                        controller
                                                                            .customerList[
                                                                                i]
                                                                            .route
                                                                            .toString(),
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
                                                                    child:
                                                                        Container(
                                                                      margin: EdgeInsets
                                                                          .only(
                                                                              top: 30),
                                                                      child: Text(
                                                                          Strings
                                                                              .photo,
                                                                          style: TextStyle(
                                                                              color: Colors.grey.shade600,
                                                                              fontSize: 13,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontFamily: "Poppins-Regular")),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    margin: EdgeInsets
                                                                        .only(
                                                                            top:
                                                                                30),
                                                                    child: Text(
                                                                        " : ",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontFamily: "Poppins-Regular")),
                                                                  ),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .topLeft,
                                                                      child: controller.customerList[i].uploadPhoto == null ||
                                                                              controller.customerList[i].uploadPhoto ==
                                                                                  "" ||
                                                                              controller.customerList[i].uploadPhoto ==
                                                                                  "null"
                                                                          ? Image
                                                                              .asset(
                                                                              'lib/Assets/Images/photo.png',
                                                                              width: 100,
                                                                              height: 100,
                                                                            )
                                                                          : Image
                                                                              .network(
                                                                              ApiConfigs.BASE_URL.replaceAll("/api/", '') + controller.customerList[i].uploadPhoto,
                                                                              height: 100,
                                                                              width: 100,
                                                                              // width: 100,
                                                                            ),
                                                                    ),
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
                                                                  Container(
                                                                    height: 30,
                                                                    width: 70,
                                                                    margin: EdgeInsets.only(
                                                                        top: 10,
                                                                        bottom:
                                                                            0),
                                                                    // width: double.infinity,
                                                                    alignment:
                                                                        Alignment
                                                                            .centerRight,
                                                                    decoration: BoxDecoration(
                                                                        color:
                                                                            colorPrimary,
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                30),
                                                                        border: Border.all(
                                                                            color:
                                                                                colorPrimary)),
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
                                                                              Get.to(EditSecondaryCustomer(data: controller.customerList[i]))?.then((value) => controller.viewSecondaryCustomers())
                                                                              // Navigator.pop(context)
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
                                                                        .distributor_name,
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
                                                                        .name
                                                                        .toString(),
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
                                                                        .customer_name,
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
                                                                        .endCustomer
                                                                        .toString(),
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
                                ),
                              ))
                      ],
                    );
                  })));
    });
  }
}
