// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../../Model/DailyConsolidationModel.dart';
import '../../Resource/Strings.dart';
import 'DailyConsolidationEdit.dart';

class DailyConsolidatinoItem extends StatelessWidget {
  final DailyConsolidationData data;
  const DailyConsolidatinoItem({Key? key, required this.data})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        width: MediaQuery.of(context).size.width,
        height: 155,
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
                              text: Strings.distributor_name,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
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
                    data.customerName,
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
                              text: Strings.secondarycustomers,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "        :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    data.endCustomer,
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: "Item Name",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "                           :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: SizedBox(
                      child: Text(
                        data.itemName,
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                        ),
                      ),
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
                              text: "Item Quantity",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              // ignore: prefer_const_literals_to_create_immutables
                              children: [
                        TextSpan(
                            text: "                      :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    data.quantity,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      Get.to(() => DailyConsolidationEdit(data: data));
                    },
                    child: Container(
                      height: 25,
                      width: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade400),
                          color: Color(0xffEDE7D1)),
                      child: Center(
                        child: Text(
                          'Edit',
                          style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'Poppins-Regular',
                              fontSize: 13),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ));
  }
}
