import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class CustomDetails extends StatelessWidget {
  CustomDetails({required this.colour, required this.status});
  var colour;
  var status;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15),
      width: MediaQuery.of(context).size.width,
      height: 230,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Row(
              children: [
                RichText(
                  text: TextSpan(
                      text: "Leave Type",
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontSize: 13,
                          color: Colors.grey.shade600),
                      children: [
                        TextSpan(
                            text: "                    :",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ]),
                ),
                Text("   "),
                Text("Type A",
                    style:
                        TextStyle(fontFamily: "Poppins-Regular", fontSize: 13))
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Row(
              children: [
                RichText(
                  text: TextSpan(
                      text: "Total Leave Days",
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontSize: 13,
                          color: Colors.grey.shade600),
                      children: [
                        TextSpan(
                            text: "          :",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ]),
                ),
                Text("   "),
                Text("3",
                    style:
                        TextStyle(fontFamily: "Poppins-Regular", fontSize: 13))
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Row(
              children: [
                RichText(
                  text: TextSpan(
                      text: "From Date",
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontSize: 13,
                          color: Colors.grey.shade600),
                      children: [
                        TextSpan(
                            text: "                      :",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ]),
                ),
                Text("   "),
                Text("06 July 2022",
                    style:
                        TextStyle(fontFamily: "Poppins-Regular", fontSize: 13))
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Row(
              children: [
                RichText(
                  text: TextSpan(
                      text: "To Date",
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontSize: 13,
                          color: Colors.grey.shade600),
                      children: [
                        TextSpan(
                            text: "                           :",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ]),
                ),
                Text("   "),
                Text("08 July 2022",
                    style:
                        TextStyle(fontFamily: "Poppins-Regular", fontSize: 13))
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Row(
              children: [
                RichText(
                  text: TextSpan(
                      text: "Leave Reason",
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontSize: 13,
                          color: Colors.grey.shade600),
                      children: [
                        TextSpan(
                            text: "                :",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ]),
                ),
                Text("   "),
                Text(
                  "\nLorem ipsum dolor sit amet,\nconsectetur adipiscing elit",
                  style: TextStyle(fontFamily: "Poppins-Regular", fontSize: 13),
                  maxLines: 5,
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child: Row(
              children: [
                RichText(
                  text: TextSpan(
                      text: "Status",
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontSize: 13,
                          color: Colors.grey.shade600),
                      children: [
                        TextSpan(
                            text: "                              :",
                            style: TextStyle(fontWeight: FontWeight.bold))
                      ]),
                ),
                Text("   "),
                Container(
                  width: 90,
                  height: 30,
                  decoration: BoxDecoration(
                      color: Color(colour),
                      borderRadius: BorderRadius.circular(100)),
                  child: Center(
                      child: Text(status,
                          style: TextStyle(
                              color: Colors.grey.shade900,
                              fontFamily: "Poppins-Regular",
                              fontWeight: FontWeight.w600,
                              fontSize: 12))),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
