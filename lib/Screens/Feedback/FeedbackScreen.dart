// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/SampleFeedbackController.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';
import '../Widgets/GradientButton.dart';
import 'ReviewFeedback.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({Key? key}) : super(key: key);

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  SampleFeedbackController controller = Get.put(SampleFeedbackController());
  bool loading = true;
  DateTime? startdateformat;
  DateTime? month_Controller = DateTime.now();

  Future<void> _selectArrangedOn(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      setState(() {
        controller.arrangedDate = DateFormat('yyyy-MM-dd').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        controller.arranged_on.text =
            DateFormat('dd MMM yyyy').format(d);
        print(controller.arrangedDate);
      });
  }
  Future<void> _selectSampleSendOn(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      setState(() {
        controller.sampleSendOn = DateFormat('yyyy-MM-dd').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        controller.sample_send_on.text =
            DateFormat('dd MMM yyyy').format(d);
        print(controller.sampleSendOn);
      });
  }

  Future<void> _selectNextOrderDate(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      setState(() {
        controller.nextExpectOrder = DateFormat('yyyy-MM-dd').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        controller.next_expect_order.text =
            DateFormat('dd MMM yyyy').format(d);
        print(controller.nextExpectOrder);
      });
  }
  Future<void> _selectDateRange(BuildContext context) async {
    await showMonthPicker(
      context: context,
      initialDate: DateTime.now(),
    ).then((date) {
      if (date != null) {
        setState(() {
          startdateformat = date;
        });
      }
    });
  }
  @override
  void initState() {
    super.initState();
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
              Strings.feedback,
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
          body:  SingleChildScrollView(
                    child: Container(
                  color: bgGray,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
                        height: 45,
                        padding: EdgeInsets.all(0),
                        alignment: Alignment.centerLeft,
                        child: TextField(
                          style: TextStyle(color: colorPrimary),
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.all(10),
                            hintText: Strings.associatename,
                            fillColor: textfieldGrey,
                            filled: true,
                            hintStyle: TextStyle(
                                fontSize: 14,
                                color: colorPrimary,
                                fontFamily: 'Poppins-Regular'),
                            border: InputBorder.none,
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20.0)),
                              borderSide: BorderSide(
                                  color: Colors.grey.shade300, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20.0)),
                              borderSide: BorderSide(
                                  color: Colors.grey.shade300, width: 1),
                            ),
                          ),
                          keyboardType: TextInputType.text,
                          controller: controller.asscociateNameController,
                          textInputAction: TextInputAction.next,
                        ),
                      ),

                      InkWell(
                        onTap: () {
                          _selectDateRange(context);
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 15, left: 15, right: 15),
                          width: double.infinity,
                          height: 45,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(100),
                              border:
                              Border.all(color: Colors.grey.shade400)),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:
                                    const EdgeInsets.only(left: 15),
                                    child: Text(
                                      Strings.sample_arranged_month,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontFamily: 'Poppins-Regular',
                                          fontSize: 12),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                    const EdgeInsets.only(left: 15),
                                    child: Text(
                                      startdateformat == null
                                          ? DateFormat("MMMM yyyy")
                                          .format(month_Controller!)
                                          : DateFormat("MMMM yyyy")
                                          .format(startdateformat!),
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
                                  onPressed: () {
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
                      CustomTextField(
                        controller: controller.sample_name,
                        label: Strings.sample_name,
                        isRequired: false,
                      ),
                      InkWell(
                        onTap: () {
                          _selectArrangedOn(context);
                        },
                        child: Container(
                            margin: EdgeInsets.all(15),
                            height: 45,
                            child: TextFormField(
                              controller: controller.arranged_on,
                              style: TextStyle(color: Colors.black),
                              // controller: sample_arranged_month_Controller,
                              autocorrect: true,
                              textAlign: TextAlign.justify,
                              readOnly: true,
                              decoration: InputDecoration(
                                label: Text(
                                  Strings.arranged_on,
                                ),
                                labelStyle: TextStyle(
                                    fontSize: 13,
                                    color: colorPrimary,
                                    fontFamily: 'Poppins-Regular'),
                                suffixIcon: InkWell(
                                  onTap: () {
                                    _selectArrangedOn(context);
                                  },
                                  child: Icon(
                                    Icons.calendar_today_outlined,
                                    color: colorPrimary,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.white70,
                                contentPadding: EdgeInsets.all(10.0),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                              ),
                            )),
                      ),
                      InkWell(
                        onTap: () {
                          _selectSampleSendOn(context);
                        },
                        child: Container(
                            margin: EdgeInsets.only(left: 15, right: 15),
                            height: 45,
                            child: TextFormField(
                              controller: controller.sample_send_on,
                              style: TextStyle(color: Colors.black),
                              // controller: sample_arranged_month_Controller,
                              autocorrect: true,
                              textAlign: TextAlign.justify,
                              readOnly: true,
                              decoration: InputDecoration(
                                // hintText: Strings.sample_send_on,
                                label: Text(
                                  Strings.sample_send_on,
                                ),
                                labelStyle: TextStyle(
                                    fontSize: 13,
                                    color: colorPrimary,
                                    fontFamily: 'Poppins-Regular'),
                                suffixIcon: InkWell(
                                  onTap: () {
                                    _selectSampleSendOn(context);
                                  },
                                  child: Icon(
                                    Icons.calendar_today_outlined,
                                    color: colorPrimary,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.white70,
                                contentPadding: EdgeInsets.all(10.0),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                              ),
                            )),
                      ),

                      CustomTextField(
                        controller: controller.test_feedback,
                        label: Strings.test_feedback,
                        isRequired: false,
                      ),
                      CustomTextField(
                        controller: controller.if_no_enter_reason,
                        label: Strings.enter_reason,
                        isRequired: false,
                      ),
                      CustomTextField(
                        controller: controller.if_yes_enter_business_possibility,
                        label: Strings.enter_possibility,
                        isRequired: false,
                      ),
                      InkWell(
                        onTap: () {
                          _selectNextOrderDate(context);
                        },
                        child: Container(
                            margin: EdgeInsets.only(left: 15,right: 15,top: 15,bottom: 5),
                            height: 45,
                            child: TextFormField(
                              controller: controller.next_expect_order,
                              style: TextStyle(color: Colors.black),
                              // controller: sample_arranged_month_Controller,
                              autocorrect: true,
                              textAlign: TextAlign.justify,
                              readOnly: true,
                              decoration: InputDecoration(
                                label: Text(
                                  Strings.expect_order,
                                ),
                                labelStyle: TextStyle(
                                    fontSize: 13,
                                    color: colorPrimary,
                                    fontFamily: 'Poppins-Regular'),
                                suffixIcon: InkWell(
                                  onTap: () {
                                    _selectNextOrderDate(context);
                                  },
                                  child: Icon(
                                    Icons.calendar_today_outlined,
                                    color: colorPrimary,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.white70,
                                contentPadding: EdgeInsets.all(10.0),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                              ),
                            )),
                      ),
                      CustomTextField(
                        controller: controller.remarks,
                        label: Strings.remarks,
                        isRequired: false,
                      ),
                      SizedBox(
                        height: 50,
                      ),
                      Container(
                        margin: EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                height: 40,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: colorPrimary,
                                    borderRadius: BorderRadius.circular(50),
                                    border: Border.all(color: colorPrimary)),
                                child: TextButton(
                                    child: Text(Strings.review,
                                        style: TextStyle(
                                            fontSize: 14,
                                            color: colorPrimary,
                                            fontFamily: 'Poppins-Regular',
                                            fontWeight: FontWeight.normal)),
                                    style: ButtonStyle(
                                        backgroundColor:
                                            MaterialStateProperty.all<Color>(
                                                Colors.white),
                                        // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                        foregroundColor:
                                            MaterialStateProperty.all<Color>(
                                                colorPrimary),
                                        fixedSize: MaterialStateProperty.all(
                                            const Size(200, 40)),
                                        shape: MaterialStateProperty.all<
                                                RoundedRectangleBorder>(
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(50.0),
                                          // side: BorderSide(color: colorPrimary),
                                        ))),
                                  onPressed: () {
                                      controller.review_status = true;
                                    if(startdateformat == null){
                                      controller.sample_month = month_Controller;
                                    }else{
                                      controller.sample_month = startdateformat;
                                    }
                                    controller.addClick();
                                  },
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Expanded(
                                child: GradientButton(
                                    onPressed: () {
                                      controller.review_status = false;
                                      if(startdateformat == null){
                                        controller.sample_month = month_Controller;
                                      }else{
                                        controller.sample_month = startdateformat;
                                      }
                                      controller.addClick();
                                    },
                                    height: 40,
                                    borderRadius: BorderRadius.circular(20),
                                    child: Text(Strings.submit,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontFamily: 'Poppins-Regular',
                                            fontWeight: FontWeight.normal))))
                          ],
                        ),
                      ),
                      // SizedBox(
                      //   height: 30,
                      // ),
                    ],
                  ),
                ))
              );
    });
  }
}
