import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../../Resource/Strings.dart';

class CustomList extends StatelessWidget {
  const CustomList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15),
      width: MediaQuery.of(context).size.width,
      height: 100,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        children: [
          SizedBox(
            height: 5,
          ),
          Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 310,
                      height: 40,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              RichText(
                                  text: TextSpan(
                                      text: Strings.customerName,
                                      style: TextStyle(
                                          fontFamily: "Poppins-Regular",
                                          color: Colors.grey.shade600,
                                          fontSize: 11),
                                      children: [
                                    TextSpan(
                                        text: "          :",
                                        style: TextStyle(
                                            color: Colors.grey.shade900,
                                            fontWeight: FontWeight.bold))
                                  ])),
                              Text("   "),
                              Text(
                                "Customer A",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    color: Colors.grey.shade800,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              RichText(
                                  text: TextSpan(
                                      text: Strings.paymentAmount,
                                      style: TextStyle(
                                          fontFamily: "Poppins-Regular",
                                          color: Colors.grey.shade600,
                                          fontSize: 11),
                                      children: [
                                    TextSpan(
                                        text: "        :",
                                        style: TextStyle(
                                            color: Colors.grey.shade900,
                                            fontWeight: FontWeight.bold))
                                  ])),
                              Text("    "),
                              Text(
                                "₹1000",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    color: Colors.grey.shade800,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: (() {}),
                      child: Container(
                        margin: EdgeInsets.only(bottom: 10),
                        width: 30,
                        height: 40,
                        child: Column(
                          children: [
                            ImageIcon(
                                AssetImage("lib/Assets/Images/downcircle.png"))
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              DottedLine(
                direction: Axis.horizontal,
                lineLength: double.infinity,
                lineThickness: 1.1,
                dashLength: 4.0,
                dashColor: Color(0xffAD8D14).withOpacity(.5),
                dashRadius: 0.0,
                dashGapLength: 4.0,
                dashGapRadius: 0.0,
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: 45,
                    height: 25,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          100,
                        ),
                        border: Border.all(color: Colors.grey.shade400),
                        color: Color(0xffEDE7D1)),
                    child: Center(
                      child: Text(
                        Strings.edit,
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            fontSize: 12,
                            color: Colors.grey.shade800),
                      ),
                    ),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
