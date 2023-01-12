import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../../Resource/Strings.dart';

class AmountsTile extends StatelessWidget {
  const AmountsTile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15),
      width: MediaQuery.of(context).size.width,
      height: 65,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
          color: Colors.white),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "0-30 Days",
              style: TextStyle(
                  fontFamily: "Poppins-Regular",
                  color: Colors.grey.shade700,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: RichText(
                text: TextSpan(
                    text: Strings.outStandingAmount,
                    style: TextStyle(
                      fontFamily: "Poppins-Regular",
                      color: Colors.grey.shade700,
                      fontSize: 11,
                    ),
                    children: [
                  TextSpan(
                      text: "       :",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade900)),
                  TextSpan(text: "   "),
                  TextSpan(
                      text: "₹1000",
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade800))
                ])),
          ),
        ],
      ),
    );
  }
}
