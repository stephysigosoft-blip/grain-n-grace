// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';

import '../../Controllers/SampleFeedbackController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/InternetAvailability.dart';

import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';

class ReviewFeedback extends StatefulWidget {
  ReviewFeedback( this.body, {Key? key}) : super(key: key);
  static String routeName = "/review_feedback";
  Map<String, String> body;
  @override
  State<ReviewFeedback> createState() => _ReviewFeedbackState();
}

class _ReviewFeedbackState extends State<ReviewFeedback> {
  SampleFeedbackController controller = Get.put(SampleFeedbackController());
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    const double verticalGap = 20;
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return Scaffold(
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
          Strings.review_feeback,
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
      backgroundColor: Colors.white,
      body:
          // _isLoading
          //     ?  Container(
          //     color: Colors.white,
          //     child:Center(
          //       child: CircularProgressIndicator(
          //         color: colorPrimary,
          //       ),
          //     ))
          //     :
          SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Container(
          padding: const EdgeInsets.all(10),
          color: Colors.white,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.name_of_associate,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['associate_name']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.sample_arranged_month,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['sample_arranged_month']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.sample_name,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['sample_name']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.arranged_on,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['arranged_on']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.sample_send_on,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['sample_send_on']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.test_feedback,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['test_feedback']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.reason,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['if_no_enter_reason']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.expect_order,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['next_expect_order']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: verticalGap,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    Strings.remarks,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 13,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    widget.body['remarks']!,
                    style: TextStyle(
                        fontFamily: 'Poppins-Regular',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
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
                          child: Text(Strings.cancel,
                              style: TextStyle(
                                  fontSize: 14,
                                  color: colorPrimary,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.normal)),
                          style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all<Color>(
                                  Colors.white),
                              // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                              foregroundColor: MaterialStateProperty.all<Color>(
                                  colorPrimary),
                              fixedSize: MaterialStateProperty.all(
                                  const Size(200, 40)),
                              shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50.0),
                                // side: BorderSide(color: colorPrimary),
                              ))),
                          onPressed: () => {Get.back()}),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Expanded(
                      child: GradientButton(
                          onPressed: () {
                            controller.review_status = false;
                            controller.addClick();
                            Get.back();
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
          ]),
        ),
      ),
    );
  }
}
