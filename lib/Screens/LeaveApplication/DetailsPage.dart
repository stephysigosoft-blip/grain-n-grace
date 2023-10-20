// ignore_for_file: prefer_const_constructors

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class DeatailsPage extends StatefulWidget {
    final String approver_name;
  final String LeaveApproverid;
  final String employeename;
  final String Date;
    final String totaldays;

  const DeatailsPage({Key? key, required this.approver_name, required this.LeaveApproverid, required this.employeename, required this.Date, required this.totaldays}) : super(key: key);

  @override
  State<DeatailsPage> createState() => _DeatailsPageState();
}

class _DeatailsPageState extends State<DeatailsPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        height: 120,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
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
                              text: "Total Leave Days",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              // ignore: prefer_const_literals_to_create_immutables
                              children: [
                        TextSpan(
                            text: "                :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                  widget.totaldays,
                    style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'Poppins-Regular',
                        fontWeight: FontWeight.bold),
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
                              text: "Leave Approver name",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              // ignore: prefer_const_literals_to_create_immutables
                              children: [
                        TextSpan(
                            text: "      :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Text(
                      widget.approver_name,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          fontWeight: FontWeight.bold),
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
                              text: "Leave Approver email",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "       :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Text(
                     widget.LeaveApproverid,
                     overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          fontWeight: FontWeight.bold),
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
                              text: "Posting Date",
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
                  widget.Date,
                    style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'Poppins-Regular',
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ],
          ),
        ));
  }
}
