import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:grain_n_grace/Resource/Strings.dart';

class ChefTile extends StatelessWidget {
  const ChefTile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        width: MediaQuery.of(context).size.width,
        height: 110,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: "Total Demo Scheduled",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "             :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '7',
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: "total Demo Done",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "                        :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '6',
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: Strings.feedback,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "                                     :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 21,
                  ),
                  Text(
                    '3',
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: "percentage of Achievement",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              // ignore: prefer_const_literals_to_create_immutables
                              children: [
                        TextSpan(
                            text: "   :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    '90',
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
            ],
          ),
        ));
  }
}
