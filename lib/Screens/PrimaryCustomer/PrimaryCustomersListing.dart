// ignore_for_file: prefer_const_constructors

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Configs/ApiConfigs.dart';
import '../../Controllers/HelperController.dart';
import '../../Controllers/PrimaryCustomerController.dart';
import '../../Controllers/PrimaryCustomerListingController.dart';
import '../../Model/ViewPrimaryCustomerModel.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import '../Widgets/NoDataWidget.dart';
import 'EditPrimaryCustomer.dart';
import 'ExpansionTileCustom.dart';

class PrimaryCustomersListing extends StatefulWidget {
  const PrimaryCustomersListing({Key? key}) : super(key: key);

  @override
  State<PrimaryCustomersListing> createState() =>
      _PrimaryCustomersListingState();
}

class _PrimaryCustomersListingState extends State<PrimaryCustomersListing> {
  ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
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
      Get.find<PrimaryCustomerListingController>().itemCount =
          Get.find<PrimaryCustomerListingController>().itemCount + 10;
      Get.find<PrimaryCustomerListingController>().startCount =
          Get.find<PrimaryCustomerListingController>().startCount + 10;
      // loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<PrimaryCustomerListingController>().loadMore(true);
      List<Message> data = await Get.find<PrimaryCustomerListingController>()
          .viewPrimaryCustomersAPICall();
      List<Message> newCustomerList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          newCustomerList.add(e);
        }
        Get.find<PrimaryCustomerListingController>()
            .customerList
            .addAll(newCustomerList);
        Get.find<PrimaryCustomerListingController>().update();
      }
      print(
          'array length:${Get.find<PrimaryCustomerListingController>().customerList.length}');
      Get.find<PrimaryCustomerListingController>().loadMore(false);
      Get.find<PrimaryCustomerListingController>().update();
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
              Strings.viewPrimaryCustomers,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Poppins-Regular',
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              InkWell(
                onTap: () {
                  Get.put(HelperContrller()).fetchEmployee();
                  // Get.to(NotificationsListing());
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
              child: GetBuilder<PrimaryCustomerListingController>(
                init: PrimaryCustomerListingController(),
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
                },
                builder: (controller) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 65,
                        margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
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
                          items: controller.employeeList,
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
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
                            controller.viewPrimaryCustomers();                       },
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 65,
                        margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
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
                          items: controller.distributorsData,
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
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
                          onChanged: (value) {
                            controller.distibutor_name = value!;

                            controller.customerList.clear();
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.viewPrimaryCustomers();
                          },
                          // selectedItem: controller.distributorsData.isNotEmpty
                          //     ? controller.distributorsData.first
                          //     : "",
                        ),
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
                          items: controller.territoryData,
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              label: Text(
                                Strings.territory,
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
                            controller.territory = value!;
                            controller.customerList.clear();
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.viewPrimaryCustomers();
                          },
                          // selectedItem: controller.territoryData.isNotEmpty
                          //     ? controller.territoryData.first
                          //     : "",
                        ),
                      ),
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
                                    ? NoDataWidget()
                                    : Column(
                                        children: [
                                          ListView.builder(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder:
                                                (BuildContext context, int i) {
                                              final DateFormat formatter =
                                                  DateFormat('dd MMM yyy');
                                              // final String bookingDateFormated =
                                              // formatter.format(previousPrescriptionsList[index].createdAt);
                                              return ExpansionTileCustom(
                                                  editClick: () {
                                                    Get.to(EditPrimaryCustomer(
                                                            data: controller
                                                                    .customerList[
                                                                i]))
                                                        ?.then((value) => controller
                                                            .viewPrimaryCustomers());
                                                  },
                                                  headerBackgroundColor:
                                                      Colors.white,
                                                  iconColor: Colors.black,
                                                  // ignore: sort_child_properties_last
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
                                                                          .type,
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
                                                                          .customerList[
                                                                              i]
                                                                          .customerType,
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
                                                                          .customer_group,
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
                                                                          .customerList[
                                                                              i]
                                                                          .customerGroup,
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
                                                                          .territory,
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
                                                                          .customerList[
                                                                              i]
                                                                          .territory,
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
                                                                          .taxid,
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
                                                                          .customerList[
                                                                              i]
                                                                          .taxId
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
                                                                          .gst,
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
                                                                          .customerList[
                                                                              i]
                                                                          .gstCategory,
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
                                                                          .addressline1,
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
                                                                      controller.customerList[i].address_line1.toString() == "null"
                                                                          ? ""
                                                                          : controller
                                                                              .customerList[
                                                                                  i]
                                                                              .address_line1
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
                                                                          .addressline2,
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
                                                                      controller.customerList[i].address_line2.toString() == "null"
                                                                          ? ""
                                                                          : controller
                                                                              .customerList[
                                                                                  i]
                                                                              .address_line2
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
                                                                          .city,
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
                                                                      controller.customerList[i].city.toString() == "null"
                                                                          ? ""
                                                                          : controller
                                                                              .customerList[
                                                                                  i]
                                                                              .city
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
                                                                          .stateorprovince,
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
                                                                      controller.customerList[i].state.toString() == "null"
                                                                          ? ""
                                                                          : controller
                                                                              .customerList[
                                                                                  i]
                                                                              .state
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
                                                                          .mobile,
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
                                                                      "+91 " +
                                                                          controller
                                                                              .customerList[
                                                                                  i]
                                                                              .mobileNo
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
                                                          const SizedBox(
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
                                                                          .email,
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
                                                                          .customerList[
                                                                              i]
                                                                          .emailId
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
                                                                          .route,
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
                                                                  child:
                                                                      Container(
                                                                    margin: EdgeInsets
                                                                        .only(
                                                                            top:
                                                                                30),
                                                                    child: Text(
                                                                        Strings
                                                                            .photo,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .grey.shade600,
                                                                            fontSize:
                                                                                13,
                                                                            fontWeight:
                                                                                FontWeight.normal,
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
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Align(
                                                                    alignment:
                                                                        Alignment
                                                                            .topLeft,
                                                                    child: controller.customerList[i].image == null ||
                                                                            controller.customerList[i].image ==
                                                                                "" ||
                                                                            controller.customerList[i].image ==
                                                                                "null"
                                                                        ? Image
                                                                            .asset(
                                                                            'lib/Assets/Images/photo.png',
                                                                            width:
                                                                                100,
                                                                            height:
                                                                                100,
                                                                          )
                                                                        : Image
                                                                            .network(
                                                                            ApiConfigs.BASE_URL.replaceAll("/api/", '') +
                                                                                controller.customerList[i].image,
                                                                            height:
                                                                                100,
                                                                            width:
                                                                                100,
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
                                                                  margin: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              10,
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
                                                                            borderRadius:
                                                                                BorderRadius.circular(30.0),
                                                                            // side: BorderSide(color: colorPrimary),
                                                                          ))),
                                                                      onPressed: () => {
                                                                            print("image " +
                                                                                controller.customerList[i].image.toString()),
                                                                            Get.to(EditPrimaryCustomer(data: controller.customerList[i]))?.then((value) =>
                                                                                controller.viewPrimaryCustomers())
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
                                                                      .fullname,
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
                                                                      .customerName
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
                                            itemCount:
                                                controller.customerList.length,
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
                },
              )));
    });
  }
}
