import 'dart:ui';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/AttendanceController.dart';
import 'package:grain_n_grace/Controllers/LeaveController.dart';
import 'package:grain_n_grace/Screens/LeaveApplication/DetailsPage.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class LeaveApplication extends StatefulWidget {
  const LeaveApplication({Key? key}) : super(key: key);

  @override
  State<LeaveApplication> createState() => _LeaveApplicationState();
}

final formKey = GlobalKey<FormState>();

class _LeaveApplicationState extends State<LeaveApplication> {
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
              Strings.liveApplication,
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
                return Obx(
                  () => controller.isLoading.value ||
                          controller.isLoadings.value
                      ? Center(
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
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 15),
                                    width: MediaQuery.of(context).size.width,
                                    height: 90,
                                    decoration: BoxDecoration(
                                        color: Color(0xffD9D9D9),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Employee Code: ${controller.leaveApproverModel!.message.isNotEmpty ? controller.leaveApproverModel?.message.first.employee : "No result"}",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11,
                                                color: Colors.grey.shade900),
                                          ),
                                          Text(
                                            "Employee Name: ${controller.leaveApproverModel!.message.isNotEmpty ? controller.leaveApproverModel?.message.first.employeeName : "No result"}",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11,
                                                color: Colors.grey.shade900),
                                          ),
                                          Text(
                                            "Department Name: ${controller.leaveApproverModel!.message.isNotEmpty ? controller.leaveApproverModel?.message.first.department : "No result"}",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11,
                                                color: Colors.grey.shade900),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 8,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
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
                                                    color:
                                                        Colors.grey.shade300)),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(80)),
                                                borderSide: BorderSide(
                                                    color:
                                                        Colors.grey.shade300)),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(80)),
                                                borderSide: BorderSide(
                                                    color:
                                                        Colors.grey.shade300)),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius
                                                                .circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade300)),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(80)),
                                                borderSide: BorderSide(
                                                    color:
                                                        Colors.grey.shade300)),
                                            label: Text(
                                              'Leave type',
                                              style: TextStyle(
                                                  color: colorPrimary
                                                      .withOpacity(0.5),
                                                  fontSize: 12,
                                                  fontFamily: 'Poppins-Regular',
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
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
                                        autoValidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        validator: (value) {
                                          if (value == null) {
                                            return "Please select a leave type";
                                          }
                                          return null;
                                        },
                                        onChanged: (Value) {
                                          controller.leavetype = Value!;
                                          if (!controller
                                                  .dateinput.text.isEmpty &&
                                              !controller
                                                  .dateinput1.text.isEmpty) {
                                            if (controller.leaveApproverModel!
                                                .message.isNotEmpty) {
                                              controller.viewLeavebalance(
                                                  controller.leaveApproverModel!
                                                      .message.first.employee);
                                            }
                                          }
                                        },
                                        selectedItem:
                                            controller.leavetype.isEmpty
                                                ? null
                                                : controller.leavetype),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextFormField(
                                      readOnly: true,
                                      controller: controller.dateinput,
                                      style:
                                          const TextStyle(color: colorPrimary),
                                      cursorColor: Colors.black,
                                      decoration: InputDecoration(
                                        suffixIcon: InkWell(
                                          onTap: () async {
                                            DateTime? pickedDate =
                                                await showDatePicker(
                                              context: context,
                                              initialDate: DateTime.now(),
                                              firstDate: DateTime.now()
                                                  .subtract(Duration(days: 30)),
                                              lastDate: DateTime.now()
                                                  .add(Duration(days: 100)),
                                            );
                                            if (pickedDate != null) {
                                              String formattedDate =
                                                  DateFormat('yyyy-MM-dd')
                                                      .format(pickedDate);
                                              setState(() {
                                                controller.dateinput.text =
                                                    formattedDate;
                                                controller.calculateTotalDays();
                                                if (!controller.dateinput.text
                                                        .isEmpty &&
                                                    !controller.dateinput1.text
                                                        .isEmpty) {
                                                  if (controller
                                                      .leaveApproverModel!
                                                      .message
                                                      .isNotEmpty) {
                                                    controller.viewLeavebalance(
                                                        controller
                                                            .leaveApproverModel!
                                                            .message
                                                            .first
                                                            .employee);
                                                  }
                                                }
                                                //set output date to TextField value.
                                              });
                                            } else {
                                              print("Date is not selected");
                                            }
                                          },
                                          child: Icon(
                                            Icons.calendar_today_outlined,
                                            color: Colors.grey.shade800,
                                          ),
                                        ),
                                        fillColor: Colors.white,
                                        filled: true,
                                        hintText: "From Date",
                                        hintStyle: const TextStyle(
                                            fontSize: 14,
                                            color: colorPrimary,
                                            fontFamily: 'Poppins-Regular'),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 20),
                                        border: InputBorder.none,
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(75),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(75),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(75),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(75),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                      ),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please select from date";
                                        }
                                        return null;
                                      },
                                      textInputAction: TextInputAction.next,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextFormField(
                                      readOnly: true,
                                      controller: controller.dateinput1,
                                      style:
                                          const TextStyle(color: colorPrimary),
                                      cursorColor: Colors.black,
                                      decoration: InputDecoration(
                                        suffixIcon: InkWell(
                                          onTap: () async {
                                            DateTime? pickedDate =
                                                await showDatePicker(
                                              context: context,
                                              initialDate: DateTime.now(),
                                              firstDate: DateTime.now()
                                                  .subtract(Duration(days: 30)),
                                              lastDate: DateTime.now()
                                                  .add(Duration(days: 100)),
                                            );
                                            if (pickedDate != null) {
                                              String formattedDate =
                                                  DateFormat('yyyy-MM-dd')
                                                      .format(pickedDate);
                                              setState(() {
                                                controller.dateinput1.text =
                                                    formattedDate; //set output date to TextField value.
                                                controller.calculateTotalDays();
                                                if (controller
                                                    .leaveApproverModel!
                                                    .message
                                                    .isNotEmpty) {
                                                  controller.viewLeavebalance(
                                                      controller
                                                          .leaveApproverModel!
                                                          .message
                                                          .first
                                                          .employee);
                                                }
                                              });
                                            } else {
                                              print("Date is not selected");
                                            }
                                          },
                                          child: Icon(
                                            Icons.calendar_today_outlined,
                                            color: Colors.grey.shade800,
                                          ),
                                        ),
                                        fillColor: Colors.white,
                                        filled: true,
                                        hintText: "To Date",
                                        hintStyle: const TextStyle(
                                            fontSize: 14,
                                            color: colorPrimary,
                                            fontFamily: 'Poppins-Regular'),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 20),
                                        border: InputBorder.none,
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(75),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(75),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(75),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(75),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                      ),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please select to date";
                                        }
                                        return null;
                                      },
                                      textInputAction: TextInputAction.next,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextFormField(
                                      readOnly: true,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      keyboardType: TextInputType.number,
                                      controller: controller.leavebalance,
                                      style:
                                          const TextStyle(color: colorPrimary),
                                      cursorColor: Colors.black,
                                      decoration: InputDecoration(
                                        fillColor: Colors.white,
                                        filled: true,
                                        hintText: "Leave Balance",
                                        hintStyle: const TextStyle(
                                            fontSize: 14,
                                            color: colorPrimary,
                                            fontFamily: 'Poppins-Regular'),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 20),
                                        border: InputBorder.none,
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(80),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(80),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(80),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(80),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                      ),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please enter your leave balance";
                                        }

                                        return null;
                                      },
                                      textInputAction: TextInputAction.next,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Checkbox(
                                        activeColor: Colors.amber,
                                        value: controller.dayleave.value,
                                        onChanged: (value) {
                                          controller.dayleave.value = value!;
                                          controller.update();
                                        },
                                      ),
                                      Text(
                                        "Half day",
                                        style: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextFormField(
                                      controller: controller.leavereason,
                                      style:
                                          const TextStyle(color: colorPrimary),
                                      cursorColor: Colors.black,
                                      decoration: InputDecoration(
                                        fillColor: Colors.white,
                                        filled: true,
                                        hintText: "Leave Reason",
                                        hintStyle: const TextStyle(
                                            fontSize: 14,
                                            color: colorPrimary,
                                            fontFamily: 'Poppins-Regular'),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 20),
                                        border: InputBorder.none,
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(75),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(75),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(75),
                                          borderSide: BorderSide(
                                            color: Colors.grey.shade300,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(75),
                                            borderSide: BorderSide(
                                              color: Colors.grey.shade300,
                                            )),
                                      ),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please enter leave reason";
                                        }
                                        return null;
                                      },
                                      textInputAction: TextInputAction.next,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  DeatailsPage(
                                    LeaveApproverid: controller
                                            .leaveApproverModel!
                                            .message
                                            .isNotEmpty
                                        ? controller.leaveApproverModel!.message
                                            .first.leaveApproverId
                                        : "No result",
                                    approver_name: controller
                                            .leaveApproverModel!
                                            .message
                                            .isNotEmpty
                                        ? controller.leaveApproverModel!.message
                                            .first.leaveApproverName
                                        : "No result",
                                    employeename: controller.leaveApproverModel!
                                            .message.isNotEmpty
                                        ? controller.leaveApproverModel!.message
                                            .first.leaveApproverName
                                        : "No result",
                                    Date: controller.date,
                                    totaldays: controller.totalDays.toString(),
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 30),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        InkWell(
                                          onTap: () {},
                                          child: Container(
                                            height: 40,
                                            width: 160,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                                border: Border.all(
                                                  width: 2,
                                                  color: colorPrimary,
                                                )),
                                            child: Center(
                                              child: Text(
                                                "CANCEL",
                                                style: TextStyle(
                                                    fontFamily:
                                                        "Poppins-Regular",
                                                    color: colorPrimary,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            if (formKey.currentState!
                                                .validate()) {
                                              controller.LeaveApplication(
                                                controller.leaveApproverModel!
                                                    .message.first.employee,
                                                controller
                                                    .leaveApproverModel!
                                                    .message
                                                    .first
                                                    .leaveApproverName,
                                              );
                                            }
                                          },
                                          child: Container(
                                            height: 40,
                                            width: 160,
                                            decoration: BoxDecoration(
                                                color: colorPrimary,
                                                borderRadius:
                                                    BorderRadius.circular(100)),
                                            child: Center(
                                              child: Text(
                                                "SUBMIT",
                                                style: TextStyle(
                                                    fontFamily:
                                                        "Poppins-Regular",
                                                    color: Colors.white,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                );
              })),
    );
  }
}
