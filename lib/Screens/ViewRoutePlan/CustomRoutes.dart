import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class CustomRouts extends StatelessWidget {
  // CustomRouts({required this.route, required this.date});
  // var route;
  // var date;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 170,
            height: 190,
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    RichText(
                        text: TextSpan(
                            text: "Route",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontSize: 12,
                                color: Colors.grey.shade600),
                            children: [
                          TextSpan(
                            text: "   :",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800),
                          )
                        ])),
                    Text("   "),
                    Text(
                      "Route A",
                      style: TextStyle(
                          color: Colors.grey.shade800,
                          fontFamily: "Poppins-Regular",
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    RichText(
                        text: TextSpan(
                            text: "Route",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontSize: 12,
                                color: Colors.grey.shade600),
                            children: [
                          TextSpan(
                            text: "   :",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800),
                          )
                        ])),
                    Text("   "),
                    Text(
                      "Route B",
                      style: TextStyle(
                          color: Colors.grey.shade800,
                          fontFamily: "Poppins-Regular",
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    RichText(
                        text: TextSpan(
                            text: "Route",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontSize: 12,
                                color: Colors.grey.shade600),
                            children: [
                          TextSpan(
                            text: "   :",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800),
                          )
                        ])),
                    Text("   "),
                    Text(
                      "Route C",
                      style: TextStyle(
                          color: Colors.grey.shade800,
                          fontFamily: "Poppins-Regular",
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    RichText(
                        text: TextSpan(
                            text: "Route",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontSize: 12,
                                color: Colors.grey.shade600),
                            children: [
                          TextSpan(
                            text: "   :",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800),
                          )
                        ])),
                    Text("   "),
                    Text(
                      "Route D",
                      style: TextStyle(
                          color: Colors.grey.shade800,
                          fontFamily: "Poppins-Regular",
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    RichText(
                        text: TextSpan(
                            text: "Route",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontSize: 12,
                                color: Colors.grey.shade600),
                            children: [
                          TextSpan(
                            text: "   :",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800),
                          )
                        ])),
                    Text("   "),
                    Text(
                      "Route E",
                      style: TextStyle(
                          color: Colors.grey.shade800,
                          fontFamily: "Poppins-Regular",
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    RichText(
                        text: TextSpan(
                            text: "Route",
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                fontSize: 12,
                                color: Colors.grey.shade600),
                            children: [
                          TextSpan(
                            text: "   :",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800),
                          )
                        ])),
                    Text("   "),
                    Text(
                      "Route F",
                      style: TextStyle(
                          color: Colors.grey.shade800,
                          fontFamily: "Poppins-Regular",
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                )
              ],
            ),
          ),
          Container(
            width: 170,
            height: 190,
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        RichText(
                            text: TextSpan(
                                text: "Date",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 12,
                                    color: Colors.grey.shade600),
                                children: [
                              TextSpan(
                                text: "   :",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800),
                              )
                            ])),
                        Text("  "),
                        Text(
                          "6 July 2022",
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        RichText(
                            text: TextSpan(
                                text: "Date",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 12,
                                    color: Colors.grey.shade600),
                                children: [
                              TextSpan(
                                text: "   :",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800),
                              )
                            ])),
                        Text("  "),
                        Text(
                          "6 July 2022",
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        RichText(
                            text: TextSpan(
                                text: "Date",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 12,
                                    color: Colors.grey.shade600),
                                children: [
                              TextSpan(
                                text: "   :",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800),
                              )
                            ])),
                        Text("  "),
                        Text(
                          "6 July 2022",
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        RichText(
                            text: TextSpan(
                                text: "Date",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 12,
                                    color: Colors.grey.shade600),
                                children: [
                              TextSpan(
                                text: "   :",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800),
                              )
                            ])),
                        Text("  "),
                        Text(
                          "6 July 2022",
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        RichText(
                            text: TextSpan(
                                text: "Date",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 12,
                                    color: Colors.grey.shade600),
                                children: [
                              TextSpan(
                                text: "   :",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800),
                              )
                            ])),
                        Text("  "),
                        Text(
                          "6 July 2022",
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        RichText(
                            text: TextSpan(
                                text: "Date",
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 12,
                                    color: Colors.grey.shade600),
                                children: [
                              TextSpan(
                                text: "   :",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800),
                              )
                            ])),
                        Text("  "),
                        Text(
                          "6 July 2022",
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
