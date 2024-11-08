// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/EmployeeController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class TodaysVisit extends StatefulWidget {
  const TodaysVisit({Key? key}) : super(key: key);

  @override
  State<TodaysVisit> createState() => _TodaysVisitState();
}

class _TodaysVisitState extends State<TodaysVisit> {
  bool checkedValue = false;
  bool checkedValue1 = false;

  final customerDropDown = GlobalKey<DropdownSearchState>();
  final secondaryCustomerDropDown = GlobalKey<DropdownSearchState>();
  final formKey = GlobalKey<FormState>();
  final visitKey = GlobalKey<FormState>();

  Customer? customer;
  Customer? secondaryCustomer;

  Customer? dummyCustomer =
      Customer(customerId: "", customerName: Strings.primarycustomers);
  Customer? dummysecondaryCustomer =
      Customer(customerId: "", customerName: Strings.secondarycustomers);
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
            body: GetBuilder<EmployeeController>(
              init: EmployeeController(),
              initState: (_) {},
              didChangeDependencies: (state) async {
                await Get.put(HelperContrller()).customerIdAndName().then(
                    (value) =>
                        state.controller?.customerIdAndName.addAll(value));
                await Get.put(HelperContrller())
                    .getRoutes()
                    .then((value) => state.controller?.routeList.addAll(value));
                await Get.put(HelperContrller())
                    .secondaryCustomerIdAndName()
                    .then((value) => state
                        .controller?.secondaryCustomerIdAndName
                        .addAll(value));
                state.controller?.dateController.text =
                    DateFormat('dd MMM yyyy').format(DateTime.now());
                state.controller?.update();
              },
              builder: (controller) {
                return controller.secondaryCustomerIdAndName.isEmpty ||
                        controller.routeList.isEmpty ||
                        controller.customerIdAndName.isEmpty
                    ? Center(
                        child: CircularProgressIndicator(),
                      )
                    : SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: SingleChildScrollView(
                          child: Form(
                            key: formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextFormField(
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Enter the Date";
                                        }
                                        return null;
                                      },
                                      onTap: () {
                                        controller.selectDatePicker(context);
                                      },
                                      controller: controller.dateController,
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          hintText: "Today’s Date",
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.only(
                                      left: 35, right: 10, top: 0, bottom: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Expanded(
                                        child: Row(children: [
                                          Text(
                                            "Single",
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontSize: 14,
                                            ),
                                          ),
                                          Checkbox(
                                              value: controller.single.value,
                                              onChanged: (value) {
                                                controller.single.value =
                                                    value!;
                                                controller.update();
                                              })
                                        ]),
                                      ),
                                      Expanded(
                                        child: Row(children: [
                                          Text(
                                            "Joint",
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontSize: 14,
                                            ),
                                          ),
                                          Checkbox(
                                              value: controller.joint.value,
                                              onChanged: (value) {
                                                controller.joint.value = value!;
                                                controller.update();
                                              })
                                        ]),
                                      ),
                                      SizedBox(
                                        width: 165,
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 15),
                                          child: TextFormField(
                                            readOnly: controller.joint.value
                                                ? false
                                                : true,
                                            validator: (value) {
                                              if (value!.isEmpty &&
                                                  controller.joint.value) {
                                                return "Enter a value";
                                              }
                                              return null;
                                            },
                                            controller:
                                                controller.toWhomController,
                                            decoration: InputDecoration(
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                        vertical: 10,
                                                        horizontal: 10),
                                                fillColor: controller.joint.value
                                                    ? Colors.white
                                                    : Colors.grey.shade300,
                                                filled: true,
                                                border: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade300,
                                                        width: 1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100)),
                                                errorBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade300,
                                                        width: 1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100)),
                                                focusedErrorBorder: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade300,
                                                        width: 1),
                                                    borderRadius: BorderRadius.circular(100)),
                                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300, width: 1), borderRadius: BorderRadius.circular(100)),
                                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300, width: 1), borderRadius: BorderRadius.circular(100)),
                                                hintText: "With Whom",
                                                hintStyle: TextStyle(
                                                  color: Colors.grey.shade900,
                                                  fontFamily: "Poppins-Regular",
                                                  fontSize: 14,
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
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: DropdownSearch<String>(
                                    popupProps: const PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    items: controller.routeList,
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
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
                                          focusedErrorBorder:
                                              OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          hintText: Strings.route,
                                          floatingLabelBehavior: FloatingLabelBehavior.never,
                                          hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(
                                      icon: Image.asset(
                                        'lib/Assets/Images/upanddownarrow.png',
                                        height: 14,
                                        width: 14,
                                        color: Colors.grey.shade900,
                                      ),
                                    ),
                                    onChanged: (String? value) {
                                      controller.route = value!;
                                    },
                                    validator: (value) {
                                      if (value == null) {
                                        return "Select a route";
                                      }
                                      return null;
                                    },
                                    selectedItem: controller.route.isEmpty
                                        ? null
                                        : controller.route,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Form(
                                  key: visitKey,
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: DropdownSearch<Customer>(
                                          key: customerDropDown,
                                          popupProps: const PopupProps.menu(
                                            showSearchBox: true,
                                          ),
                                          itemAsString: (Customer item) =>
                                              item.customerName,
                                          items: controller.customerIdAndName,
                                          dropdownDecoratorProps:
                                              DropDownDecoratorProps(
                                            dropdownSearchDecoration: InputDecoration(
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
                                                    borderSide: BorderSide(color: Colors.grey.shade300)),
                                                focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                hintText: Strings.primarycustomers,
                                                floatingLabelBehavior: FloatingLabelBehavior.never,
                                                hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                          ),
                                          dropdownButtonProps:
                                              DropdownButtonProps(
                                            icon: Image.asset(
                                              'lib/Assets/Images/upanddownarrow.png',
                                              height: 14,
                                              width: 14,
                                              color: Colors.grey.shade900,
                                            ),
                                          ),
                                          onChanged: (Customer? value) {
                                            if (value != null) {
                                              controller.primaryCustomer =
                                                  value?.customerId ?? "";
                                              customer = value;
                                              print(controller.primaryCustomer);
                                            }
                                          },
                                          validator: (value) {
                                            if (value == null) {
                                              return "Select Primary customer";
                                            }
                                            return null;
                                          },
                                          selectedItem: customer,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: DropdownSearch<Customer>(
                                          key: secondaryCustomerDropDown,
                                          popupProps: const PopupProps.menu(
                                            showSearchBox: true,
                                          ),
                                          itemAsString: (Customer item) =>
                                              item.customerName,
                                          items: controller
                                              .secondaryCustomerIdAndName,
                                          dropdownDecoratorProps:
                                              DropDownDecoratorProps(
                                            dropdownSearchDecoration: InputDecoration(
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
                                                    borderSide: BorderSide(color: Colors.grey.shade300)),
                                                focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                hintText: Strings.secondarycustomers,
                                                floatingLabelBehavior: FloatingLabelBehavior.never,
                                                hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                          ),
                                          validator: (value) {
                                            if (value == null) {
                                              return "Select secondary customer";
                                            }
                                            return null;
                                          },
                                          dropdownButtonProps:
                                              DropdownButtonProps(
                                            icon: Image.asset(
                                              'lib/Assets/Images/upanddownarrow.png',
                                              height: 14,
                                              width: 14,
                                              color: Colors.grey.shade900,
                                            ),
                                          ),
                                          onChanged: (Customer? value) {
                                            if (value != null) {
                                              controller.secondaryCustomer =
                                                  value?.customerId ?? "";
                                              secondaryCustomer = value;
                                              print(
                                                  controller.secondaryCustomer);
                                            }
                                          },
                                          selectedItem: secondaryCustomer,
                                        ),
                                      ),
                                     
                                        Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: DropdownSearch<Customer>(
                                          key: secondaryCustomerDropDown,
                                          popupProps: const PopupProps.menu(
                                            showSearchBox: true,
                                          ),
                                          itemAsString: (Customer item) =>
                                              item.customerName,
                                         
                                          dropdownDecoratorProps:
                                              DropDownDecoratorProps(
                                            dropdownSearchDecoration: InputDecoration(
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
                                                    borderSide: BorderSide(color: Colors.grey.shade300)),
                                                focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                hintText: Strings.thirdCustomer,
                                                floatingLabelBehavior: FloatingLabelBehavior.never,
                                                hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                          ),
                                          validator: (value) {
                                            if (value == null) {
                                              return "Select third customer";
                                            }
                                            return null;
                                          },
                                          dropdownButtonProps:
                                              DropdownButtonProps(
                                            icon: Image.asset(
                                              'lib/Assets/Images/upanddownarrow.png',
                                              height: 14,
                                              width: 14,
                                              color: Colors.grey.shade900,
                                            ),
                                          ),
                                          onChanged: (Customer? value) {
                                           
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 15, right: 15),
                                        child: TextFormField(
                                          onTap: () async {
                                            controller.startTime =
                                                await controller
                                                    .selectTime(context);
                                            controller
                                                    .startTimeController.text =
                                                controller.startTime!
                                                    .format(context);
                                          },
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return "Select start time";
                                            }
                                            return null;
                                          },
                                          readOnly: true,
                                          controller:
                                              controller.startTimeController,
                                          decoration: InputDecoration(
                                              fillColor: Colors.white,
                                              filled: true,
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              focusedErrorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              contentPadding: EdgeInsets.symmetric(
                                                  vertical: 10, horizontal: 15),
                                              hintStyle: TextStyle(color: Colors.grey.shade800, fontSize: 14),
                                              hintText: "Start Time",
                                              border: InputBorder.none,
                                              suffixIcon: ImageIcon(
                                                AssetImage(
                                                  "lib/Assets/Images/clock.png",
                                                ),
                                                color: Colors.grey.shade900,
                                              )),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 15, right: 15),
                                        child: TextFormField(
                                          onTap: () async {
                                            controller.endTime =
                                                await controller
                                                    .selectTime(context);
                                            controller.endTimeController.text =
                                                controller.endTime!
                                                    .format(context);
                                          },
                                          readOnly: true,
                                          controller:
                                              controller.endTimeController,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return "Select End time";
                                            }
                                            return null;
                                          },
                                          decoration: InputDecoration(
                                              fillColor: Colors.white,
                                              filled: true,
                                              hintText: "End Time",
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              focusedErrorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color:
                                                          Colors.grey.shade300,
                                                      width: 1),
                                                  borderRadius: BorderRadius.circular(
                                                      100)),
                                              contentPadding: EdgeInsets.symmetric(
                                                  vertical: 10, horizontal: 15),
                                              hintStyle: TextStyle(color: Colors.grey.shade800, fontSize: 14),
                                              border: InputBorder.none,
                                              suffixIcon: ImageIcon(
                                                AssetImage(
                                                  "lib/Assets/Images/clock.png",
                                                ),
                                                color: Colors.grey.shade900,
                                              )),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                          onTap: () {
                                            if (visitKey.currentState!
                                                .validate()) {
                                              Map<String, dynamic> data = {
                                                "customer":
                                                    controller.primaryCustomer,
                                                "end_customer": controller
                                                    .secondaryCustomer,
                                                "start_time": timeOfDayToString(
                                                    timeOfDay:
                                                        controller.startTime!,
                                                    date: DateTime.now()),
                                                "end_time": timeOfDayToString(
                                                    timeOfDay:
                                                        controller.endTime!,
                                                    date: DateTime.now())
                                              };

                                              controller
                                                  .addDataToTodaysVisitList(
                                                      data);
                                              customerDropDown.currentState
                                                  ?.clear();
                                              secondaryCustomerDropDown
                                                  .currentState
                                                  ?.clear();
                                              setState(() {
                                                customer = null;
                                                secondaryCustomer = null;
                                              });
                                              print(customer?.customerName);
                                            }
                                          },
                                          overlayColor:
                                              MaterialStateProperty.all(
                                                  Colors.grey),
                                          child: Container(
                                            width: 175,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              color: Color(0xff554625),
                                            ),
                                            child: Center(
                                                child: Text(
                                              "ADD NEW VISIT",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            )),
                                          ))
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 40,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          Get.back();
                                        },
                                        overlayColor: MaterialStateProperty.all(
                                            Colors.grey),
                                        child: Container(
                                          width: 175,
                                          height: 45,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            border: Border.all(
                                                color: Color(0xff554625),
                                                width: 2),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "CANCEL",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: Color(0xff554625),
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                          onTap: () {
                                            if (formKey.currentState!
                                                .validate()) {
                                              controller.createTodayVisit();
                                            }
                                          },
                                          overlayColor:
                                              MaterialStateProperty.all(
                                                  Colors.grey),
                                          child: Container(
                                            width: 175,
                                            height: 45,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              color: Color(0xff554625),
                                            ),
                                            child: Center(
                                                child: Text(
                                              "SUBMIT",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            )),
                                          ))
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
              },
            )));
  }

  String timeOfDayToString(
      {required TimeOfDay timeOfDay, required DateTime date}) {
    final int hour = timeOfDay.hour;
    final int minute = timeOfDay.minute;
    return DateFormat("yyyy-MM-dd HH:mm:ss")
        .format(DateTime(date.year, date.month, date.day, hour, minute));
  }
}
