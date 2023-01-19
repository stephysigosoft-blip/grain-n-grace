import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/ProductDemo/ViewProductDemo.dart';

import '../../../Resource/Strings.dart';
import '../../ProductDemo/NewProductDemo.dart';
import '../../ProductDemo/ProductDemoFeedback.dart';
import '../../ProductDemo/ViewProductDemoFeedback.dart';

class ChefItems extends StatelessWidget {
  const ChefItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {
            Get.to(NewProductDemo());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.addnewproductdemo,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(ViewProductDemo());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewproductdemo,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(ProductDemoFeedback());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.feedback,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),

        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(ViewProductDemoFeedBack());
          }),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    "View Feedback",
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}
