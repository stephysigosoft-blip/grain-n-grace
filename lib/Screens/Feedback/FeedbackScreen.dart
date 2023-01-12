// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({Key? key}) : super(key: key);

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  var associateNameController = TextEditingController();
  var sample_arranged_month_Controller = TextEditingController();
  bool loading = true;

  String sample_arranged_month = '';

  Future<void> _selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      setState(() {
        sample_arranged_month = DateFormat('yyyy-MM-dd').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        sample_arranged_month_Controller.text =
            DateFormat('dd MMM yyyy').format(d);
        print(sample_arranged_month);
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
                Navigator.of(context).pop(true);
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
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => NotificationsListing(),
                  ));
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
          body: SingleChildScrollView(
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
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                    ),
                    keyboardType: TextInputType.text,
                    controller: associateNameController,
                    textInputAction: TextInputAction.next,
                  ),
                ),

                InkWell(
                  onTap: () {
                    _selectMonth(context);
                  },
                  child: Container(
                      margin: EdgeInsets.all(15),
                      height: 45,
                      child: TextFormField(
                        style: TextStyle(color: Colors.black),
                        controller: sample_arranged_month_Controller,
                        autocorrect: true,
                        textAlign: TextAlign.justify,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: Strings.sample_arranged_month,
                          hintStyle: TextStyle(
                              fontSize: 14,
                              color: colorPrimary,
                              fontFamily: 'Poppins-Regular'),
                          suffixIcon: InkWell(
                            onTap: () {
                              _selectMonth(context);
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
                Container(
                  margin: EdgeInsets.only(top: 0.h, left: 15, right: 15),
                  height: 45,
                  padding: EdgeInsets.all(0),
                  alignment: Alignment.centerLeft,
                  child: TextField(
                    style: TextStyle(color: colorPrimary),
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(10),
                      hintText: Strings.sample_name,
                      fillColor: Colors.white,
                      filled: true,
                      hintStyle: TextStyle(
                          fontSize: 14,
                          color: colorPrimary,
                          fontFamily: 'Poppins-Regular'),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                    ),

                    keyboardType: TextInputType.text,
                    // controller: associateNameController,
                    textInputAction: TextInputAction.next,
                  ),
                ),
                InkWell(
                  onTap: () {
                    _selectMonth(context);
                  },
                  child: Container(
                      margin: EdgeInsets.all(15),
                      height: 45,
                      child: TextFormField(
                        style: TextStyle(color: Colors.black),
                        // controller: sample_arranged_month_Controller,
                        autocorrect: true,
                        textAlign: TextAlign.justify,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: Strings.arranged_on,
                          hintStyle: TextStyle(
                              fontSize: 14,
                              color: colorPrimary,
                              fontFamily: 'Poppins-Regular'),
                          suffixIcon: InkWell(
                            onTap: () {
                              _selectMonth(context);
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
                    _selectMonth(context);
                  },
                  child: Container(
                      margin: EdgeInsets.only(left: 15, right: 15),
                      height: 45,
                      child: TextFormField(
                        style: TextStyle(color: Colors.black),
                        // controller: sample_arranged_month_Controller,
                        autocorrect: true,
                        textAlign: TextAlign.justify,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: Strings.sample_send_on,
                          hintStyle: TextStyle(
                              fontSize: 14,
                              color: colorPrimary,
                              fontFamily: 'Poppins-Regular'),
                          suffixIcon: InkWell(
                            onTap: () {
                              _selectMonth(context);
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
                      hintText: Strings.test_feedback,
                      fillColor: Colors.white,
                      filled: true,
                      hintStyle: TextStyle(
                          fontSize: 14,
                          color: colorPrimary,
                          fontFamily: 'Poppins-Regular'),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                    ),

                    keyboardType: TextInputType.text,
                    // controller: associateNameController,
                    textInputAction: TextInputAction.next,
                  ),
                ),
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
                      hintText: Strings.enter_reason,
                      fillColor: Colors.white,
                      filled: true,
                      hintStyle: TextStyle(
                          fontSize: 14,
                          color: colorPrimary,
                          fontFamily: 'Poppins-Regular'),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                    ),

                    keyboardType: TextInputType.text,
                    // controller: associateNameController,
                    textInputAction: TextInputAction.next,
                  ),
                ),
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
                      hintText: Strings.enter_possibility,
                      fillColor: Colors.white,
                      filled: true,
                      hintStyle: TextStyle(
                          fontSize: 14,
                          color: colorPrimary,
                          fontFamily: 'Poppins-Regular'),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                    ),

                    keyboardType: TextInputType.text,
                    // controller: associateNameController,
                    textInputAction: TextInputAction.next,
                  ),
                ),
                InkWell(
                  onTap: () {
                    _selectMonth(context);
                  },
                  child: Container(
                      margin: EdgeInsets.all(15),
                      height: 45,
                      child: TextFormField(
                        style: TextStyle(color: Colors.black),
                        // controller: sample_arranged_month_Controller,
                        autocorrect: true,
                        textAlign: TextAlign.justify,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: Strings.expect_order,
                          hintStyle: TextStyle(
                              fontSize: 14,
                              color: colorPrimary,
                              fontFamily: 'Poppins-Regular'),
                          suffixIcon: InkWell(
                            onTap: () {
                              _selectMonth(context);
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
                Container(
                  margin: EdgeInsets.only(top: 0.h, left: 15, right: 15),
                  height: 45,
                  padding: EdgeInsets.all(0),
                  alignment: Alignment.centerLeft,
                  child: TextField(
                    style: TextStyle(color: colorPrimary),
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(10),
                      hintText: Strings.remarks,
                      fillColor: Colors.white,
                      filled: true,
                      hintStyle: TextStyle(
                          fontSize: 14,
                          color: colorPrimary,
                          fontFamily: 'Poppins-Regular'),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20.0)),
                        borderSide:
                            BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                    ),

                    keyboardType: TextInputType.text,
                    // controller: associateNameController,
                    textInputAction: TextInputAction.next,
                  ),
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
                                    borderRadius: BorderRadius.circular(50.0),
                                    // side: BorderSide(color: colorPrimary),
                                  ))),
                              onPressed: () => {Navigator.pop(context)}),
                        ),
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Expanded(
                          child: GradientButton(
                              onPressed: () {
                                // Navigator.push(
                                //     context, MaterialPageRoute(builder: (context) => TrackDelivery()));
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
          )));
    });
  }
}
